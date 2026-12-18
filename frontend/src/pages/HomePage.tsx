import { useEffect, useState } from 'react'
import { apiGet } from '../api/client'
import type { HealthResponse } from '../types/health'

export function HomePage() {
  const [health, setHealth] = useState<HealthResponse | null>(null)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    apiGet<HealthResponse>('/health')
      .then(setHealth)
      .catch((e: Error) => setError(e.message))
  }, [])

  return (
    <main className="container">
      <h1>SKILL UP</h1>
      <p>Ish izlovchilarni ish beruvchilar bilan bog'laydigan platforma.</p>
      <p className="status">
        Backend holati:{' '}
        {error ? <span className="err">{error}</span> : health ? <span className="ok">{health.status}</span> : 'tekshirilmoqda...'}
      </p>
    </main>
  )
}
