export interface User {
  id: string
  name: string
}

export async function fetchMe(): Promise<User | null> {
  const response = await fetch('/api/me')
  if (response.status === 404) {
    return null
  }
  if (!response.ok) {
    throw new Error(`Не удалось получить профиль: ${String(response.status)}`)
  }
  return (await response.json()) as User
}

export async function createUser(name: string): Promise<User> {
  const response = await fetch('/api/users', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ name }),
  })
  if (!response.ok) {
    throw new Error(`Не удалось сохранить имя: ${String(response.status)}`)
  }
  return (await response.json()) as User
}
