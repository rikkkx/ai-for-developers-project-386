import uuid

from fastapi import APIRouter, Cookie, Depends, HTTPException, Response
from pydantic import BaseModel, ConfigDict, field_validator
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_session
from app.models import User

router = APIRouter()

COOKIE_NAME = "user_id"
COOKIE_MAX_AGE_SECONDS = 60 * 60 * 24 * 365
MIN_NAME_LENGTH = 1
MAX_NAME_LENGTH = 100


class UserOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)

    id: uuid.UUID
    name: str


class UserCreate(BaseModel):
    name: str

    @field_validator("name")
    @classmethod
    def normalize_name(cls, value: str) -> str:
        name = value.strip()
        if not MIN_NAME_LENGTH <= len(name) <= MAX_NAME_LENGTH:
            raise ValueError(f"имя должно быть от {MIN_NAME_LENGTH} до {MAX_NAME_LENGTH} символов")
        return name


async def find_user(session: AsyncSession, user_id: str | None) -> User | None:
    if user_id is None:
        return None
    try:
        parsed = uuid.UUID(user_id)
    except ValueError:
        return None
    found = await session.execute(select(User).where(User.id == parsed))
    return found.scalar_one_or_none()


@router.get("/me")
async def read_me(
    response: Response,
    user_id: str | None = Cookie(default=None),
    session: AsyncSession = Depends(get_session),
) -> UserOut:
    user = await find_user(session, user_id)
    if user is None:
        response.delete_cookie(COOKIE_NAME)
        raise HTTPException(status_code=404, detail="Пользователь не найден")
    return UserOut.model_validate(user)


@router.post("/users", status_code=201)
async def create_user(
    payload: UserCreate,
    response: Response,
    session: AsyncSession = Depends(get_session),
) -> UserOut:
    user = User(name=payload.name)
    session.add(user)
    await session.commit()
    await session.refresh(user)
    response.set_cookie(
        COOKIE_NAME,
        str(user.id),
        max_age=COOKIE_MAX_AGE_SECONDS,
        httponly=True,
        samesite="lax",
    )
    return UserOut.model_validate(user)
