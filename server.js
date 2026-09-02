import express from 'express';
import cors from 'cors';
import 'dotenv/config';
import { router } from './route.js';

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(cors());

app.use('/', router);

app.listen(PORT, () => {
    console.log(`Serveur adatheque démarré sur http://localhost:${PORT}`);
});

export default app;
