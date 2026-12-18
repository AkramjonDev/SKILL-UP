const API_URL = import.meta.env.VITE_API_URL ?? ''

export async function apiGet<T>(path: string): Promise<T> {
  const res = await fetch(`${API_URL}/api${path}`)
  if (!res.ok) {
    throw new Error(`API xatosi: ${res.status}`)
  }
  return res.json() as Promise<T>
}
