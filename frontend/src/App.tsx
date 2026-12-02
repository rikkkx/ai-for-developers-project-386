import { useEffect, useState, type SyntheticEvent } from 'react'
import { createUser, fetchMe, type User } from './api'

function App() {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState(true)
  const [name, setName] = useState('')
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    fetchMe()
      .then((me) => {
        setUser(me)
      })
      .catch(() => {
        setError('Сервер недоступен. Попробуйте обновить страницу.')
      })
      .finally(() => {
        setLoading(false)
      })
  }, [])

  const handleSubmit = (event: SyntheticEvent<HTMLFormElement>) => {
    event.preventDefault()
    setError(null)
    createUser(name)
      .then((created) => {
        setUser(created)
      })
      .catch(() => {
        setError('Не удалось сохранить имя. Попробуйте ещё раз.')
      })
  }

  if (loading) {
    return <p>Загрузка…</p>
  }

  if (user === null) {
    return (
      <main>
        <h1>Кто ты?</h1>
        <form onSubmit={handleSubmit}>
          <input
            value={name}
            onChange={(event) => {
              setName(event.target.value)
            }}
            placeholder="Ваше имя"
            autoFocus
            maxLength={100}
            aria-label="Ваше имя"
          />
          <button type="submit">Продолжить</button>
        </form>
        {error !== null && (
          <p className="error" role="alert">
            {error}
          </p>
        )}
      </main>
    )
  }

  return (
    <main>
      <h1>Привет, {user.name}!</h1>
    </main>
  )
}

export default App
