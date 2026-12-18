import { app } from './app.js'
import { env } from './config/env.js'

app.listen(env.port, () => {
  console.log(`SKILL UP backend http://localhost:${env.port} da ishga tushdi`)
})
