# 🚀 Medusa Backend Docker Commands

## ▶️ Commands

### **1. Build & Start**

```sh
docker compose up -d --build
```

### **2. View Logs**

```sh
docker compose logs -f medusa
```

### **3. Stop Containers**

```sh
docker compose down
```

### **4. Stop + Remove Volumes (Postgres Data)**

```sh
docker compose down -v
```

### **5. Rebuild After Changes**

```sh
docker compose up -d --build
```

### **6. Enter the Medusa Container Shell**

```sh
docker exec -it medusa-backend sh
```

### **7. Run Medusa Commands Inside Container**

```sh
docker exec -it medusa-backend medusa user -e admin@example.com -p supersecret --role admin
```

---

## 🔍 Verify Everything Is Running

### Check running containers:

```sh
docker ps
```

You should see:

* **medusa-backend**
* **medusa-postgres**
* **medusa-redis**


