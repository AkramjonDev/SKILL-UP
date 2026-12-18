import { Router } from 'express'
import { healthRouter } from './health.routes.js'

export const apiRouter = Router()

apiRouter.use('/health', healthRouter)
// Yangi modullar shu yerda ulanadi, masalan:
// apiRouter.use('/employers', employersRouter)
// apiRouter.use('/job-seekers', jobSeekersRouter)
