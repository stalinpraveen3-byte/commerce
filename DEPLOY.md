# Deploy ZESTO with HTTPS (Render + MongoDB Atlas, free)

1. **Atlas**: Network Access -> Add IP Address -> *Allow access from anywhere*. Copy your connection string (with `/zesto` database name).
2. **GitHub**: create a new repository and upload the whole `zesto-mern` folder (`.env` is ignored by git, never upload it).
3. **Render.com** -> New -> **Blueprint** -> pick the repository (it reads `render.yaml`).
   Fill the 3 asked values: `MONGO_URI`, `ADMIN_USER`, `ADMIN_PASSWORD`. Click **Apply**.
   (Manual alternative: New -> Web Service; Build `npm run render-build`; Start `npm start`; env `NODE_ENV=production`, `MONGO_URI`, `JWT_SECRET`, `ADMIN_USER`, `ADMIN_PASSWORD`; Health check path `/healthz`.)
4. After the build you get `https://zesto-xxxx.onrender.com`  ->  website `/`, billing app `/admin`.
5. Login at `/admin` with ADMIN_USER / ADMIN_PASSWORD, then **Setup**: UPI ID, location, contact, offer.
6. Custom domain: Render -> Settings -> Custom Domains -> add `www.yourdomain.com`, then add the DNS record Render shows. Certificate is automatic.

Free plan sleeps after ~15 min idle (first visit is slow). Paid plan keeps it awake.
