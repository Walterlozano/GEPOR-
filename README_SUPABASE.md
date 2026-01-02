# 🐷 Sistema Porcícola - Configuración Supabase

## 📋 RESUMEN EJECUTIVO

Tu sistema porcícola ha sido configurado para usar un **nuevo proyecto Supabase exclusivo**.

### ✅ Lo que YA está hecho:

1. ✅ **Proyecto Supabase creado:** `xzrvfgregsxryxvjhaxp`
2. ✅ **Credenciales actualizadas** en el código
3. ✅ **Script SQL completo** generado (`/supabase_migration.sql`)
4. ✅ **Tipos TypeScript** actualizados
5. ✅ **Utilidades de migración** creadas
6. ✅ **Componente de migración** con interfaz visual
7. ✅ **Documentación completa**

### ⏳ Lo que TÚ debes hacer:

1. ⏳ **Ejecutar el script SQL** en Supabase (5 minutos)
2. ⏳ **Configurar autenticación** Email/Password (2 minutos)
3. ⏳ **Crear usuario de prueba** (1 minuto)
4. ⏳ **Probar la aplicación** (5 minutos)

**Tiempo total estimado: 15 minutos** ⏱️

---

## 🚀 INICIO RÁPIDO (3 PASOS)

### PASO 1: Ejecutar Script SQL

```
1. Ve a: https://supabase.com/dashboard/project/xzrvfgregsxryxvjhaxp/sql
2. Click "New query"
3. Abre /supabase_migration.sql
4. Copia TODO el contenido
5. Pégalo en el editor
6. Click "Run"
7. Espera el mensaje de éxito ✅
```

### PASO 2: Configurar Autenticación

```
1. Ve a: Authentication → Providers
2. Habilita "Email" (toggle verde)
3. DESACTIVA "Confirm email" (para desarrollo)
4. Click "Save"
```

### PASO 3: Crear Usuario de Prueba

```
1. Ve a: Authentication → Users
2. Click "Add user" → "Create new user"
3. Email: admin@test.com
4. Password: Admin123!
5. Auto Confirm User: ✅
6. Click "Create user"
```

**¡Listo! 🎉 Ya puedes usar la aplicación.**

---

## 📂 ARCHIVOS IMPORTANTES

### 1. Scripts y Configuración

| Archivo | Descripción | ¿Qué hacer? |
|---------|-------------|-------------|
| `/supabase_migration.sql` | Script SQL para crear todas las tablas | **Ejecutar en Supabase SQL Editor** |
| `/utils/supabase/info.tsx` | Credenciales del proyecto | ✅ Ya configurado |
| `/src/utils/supabase-client.ts` | Cliente y tipos TypeScript | ✅ Ya configurado |

### 2. Utilidades de Migración

| Archivo | Descripción |
|---------|-------------|
| `/src/utils/migrate-to-supabase.ts` | Funciones para migrar datos |
| `/src/app/components/MigracionSupabase.tsx` | UI para migración de datos |

### 3. Documentación

| Archivo | Contenido |
|---------|-----------|
| `/INSTRUCCIONES_MIGRACION.md` | Guía paso a paso detallada |
| `/MIGRACION_COMPLETADA.md` | Resumen completo de la migración |
| `/README_SUPABASE.md` | Este archivo (inicio rápido) |

---

## 🗄️ ESTRUCTURA DE LA BASE DE DATOS

### Tablas creadas (11):

```
granjas              → Granjas porcícolas
animales             → Reproductores individuales (hembras/machos)
lotes                → Grupos de lechones/crecimiento/engorde
reproducciones       → Ciclos reproductivos (monta → parto → destete)
tratamientos         → Sanidad (vacunas, medicamentos, curaciones)
alimentacion         → Consumo de alimento
inventarios          → Stock de insumos (alimentos, medicamentos, equipos)
compras              → Registro de compras
ventas               → Registro de ventas
finanzas             → Movimientos financieros (ingresos/egresos)
usuarios             → Perfiles de usuario (nombre, rol, preferencias)
```

### Características:

✅ **Row Level Security (RLS):** Cada usuario solo ve sus datos
✅ **Triggers automáticos:** `updated_at` se actualiza solo
✅ **Índices optimizados:** Consultas rápidas
✅ **Relaciones definidas:** Foreign keys entre tablas
✅ **Vistas útiles:** Reportes pre-calculados

---

## 🔐 SEGURIDAD

### Row Level Security (RLS)

**Cada tabla tiene 4 políticas:**

```sql
✅ SELECT  → Ver solo registros con user_id = auth.uid()
✅ INSERT  → Crear solo con tu propio user_id
✅ UPDATE  → Modificar solo tus registros
✅ DELETE  → Eliminar solo tus registros
```

**Resultado:** Cada usuario está 100% aislado. No puede ver ni modificar datos de otros usuarios.

### Credenciales

```
✅ Anon Key (pública):    Configurada en /utils/supabase/info.tsx
✅ Service Role Key:      NUNCA debe ir al frontend
✅ Database Password:     Solo para acceso directo a PostgreSQL
```

---

## 🔄 MIGRACIÓN DE DATOS

### Opción 1: Migración Automática (Recomendada)

Si ya tienes datos en localStorage, usa el componente de migración:

```typescript
import { MigracionSupabase } from './components/MigracionSupabase';

// En tu aplicación
<MigracionSupabase />
```

**Funcionalidades:**

- 📤 **Migrar a Supabase:** Sube datos de localStorage a la nube
- 📥 **Backup Local:** Descarga datos de Supabase a localStorage
- 🗑️ **Limpiar localStorage:** Elimina datos locales (después de migrar)

### Opción 2: Migración Manual

```typescript
import { migrateLocalStorageToSupabase } from './utils/migrate-to-supabase';

// Ejecutar migración
const result = await migrateLocalStorageToSupabase();

if (result.success) {
  console.log('✅ Migración exitosa:', result.message);
} else {
  console.error('❌ Error:', result.errors);
}
```

### Opción 3: Exportar/Importar JSON

1. **Exporta** tus datos actuales a JSON
2. Ejecuta el script SQL en Supabase
3. **Importa** el JSON en la app (ya conectada a Supabase)
4. Los datos se guardarán automáticamente en Supabase

---

## 🧪 VERIFICACIÓN

### ✅ Checklist de Migración Exitosa

Marca cada paso cuando lo completes:

- [ ] Script SQL ejecutado sin errores
- [ ] 11 tablas creadas (verificar en Table Editor)
- [ ] Email/Password habilitado en Authentication
- [ ] Usuario de prueba creado (admin@test.com)
- [ ] Políticas RLS activas (4 por tabla)
- [ ] Login funciona correctamente
- [ ] Puedo crear una granja
- [ ] Puedo crear un animal reproductor
- [ ] Puedo crear un lote de lechones
- [ ] Los datos se guardan en Supabase (verificar en Table Editor)
- [ ] Cada usuario solo ve sus propios datos

### 🧪 Pruebas Recomendadas

1. **Autenticación:**
   ```
   ✅ Registro de nuevo usuario
   ✅ Login con email/password
   ✅ Logout
   ✅ Persistencia de sesión (recargar página)
   ```

2. **CRUD Básico:**
   ```
   ✅ Crear granja
   ✅ Editar granja
   ✅ Eliminar granja
   ✅ Ver lista de granjas
   ```

3. **Multi-usuario:**
   ```
   ✅ Crea 2 usuarios diferentes
   ✅ Cada uno crea datos
   ✅ Verifica que no ven los datos del otro
   ```

4. **Migración:**
   ```
   ✅ Exporta datos a JSON
   ✅ Importa datos desde JSON
   ✅ Verifica que se guardaron en Supabase
   ```

---

## 🛠️ TROUBLESHOOTING

### Error: "relation granjas does not exist"

**Causa:** El script SQL no se ejecutó.

**Solución:**
```
1. Ve a SQL Editor
2. Ejecuta /supabase_migration.sql
3. Espera a que termine
4. Recarga la app
```

### Error: "new row violates row-level security policy"

**Causa:** No estás autenticado o las políticas no se crearon.

**Solución:**
```
1. Verifica que hayas iniciado sesión
2. Ve a Authentication → Policies
3. Verifica que cada tabla tenga 4 políticas
4. Si no existen, ejecuta el script SQL de nuevo
```

### Error: "duplicate key value violates unique constraint"

**Causa:** Ya existe un animal con ese número de arete.

**Solución:**
```
Usa un número de arete diferente
(La combinación user_id + arete debe ser única)
```

### No puedo iniciar sesión

**Solución:**
```
1. Ve a Authentication → Users
2. Busca tu usuario
3. Si dice "Waiting for verification":
   - Click en el usuario
   - Click "Edit user"
   - Marca "Email confirmed"
   - Save
```

### Los datos no se guardan en Supabase

**Solución:**
```
1. Abre la consola del navegador (F12)
2. Busca errores en la consola
3. Verifica que las credenciales en /utils/supabase/info.tsx sean correctas
4. Verifica que estés autenticado (user_id debe existir)
```

---

## 📊 VISTAS ÚTILES

El script SQL crea estas vistas automáticamente:

### 1. `inventario_alertas`

Muestra productos con stock bajo o por vencer:

```sql
SELECT * FROM inventario_alertas 
WHERE alerta_stock = 'CRITICO' 
   OR estado_vencimiento = 'POR_VENCER';
```

### 2. `ventas_mensuales`

Resumen de ventas agrupadas por mes:

```sql
SELECT * FROM ventas_mensuales 
WHERE mes >= '2024-01-01' 
ORDER BY mes DESC;
```

### 3. `compras_mensuales`

Resumen de compras por categoría y mes:

```sql
SELECT * FROM compras_mensuales 
WHERE mes >= '2024-01-01' 
ORDER BY mes DESC, gasto_total DESC;
```

### 4. `estado_reproductivo`

Estado actual de reproducciones:

```sql
SELECT * FROM estado_reproductivo 
WHERE estado IN ('gestacion', 'parto');
```

---

## 🎯 ARQUITECTURA

```
┌──────────────────────────────────────┐
│  FRONTEND (React + TypeScript)       │
│  ┌────────────────────────────────┐  │
│  │  /src/app/App.tsx              │  │
│  │  /src/app/pages/*              │  │
│  │  /src/app/context/DataContext  │  │
│  └────────────────────────────────┘  │
│              │                        │
│              │ supabase-client.ts     │
│              ▼                        │
└──────────────────────────────────────┘
               │
               │ HTTPS
               ▼
┌──────────────────────────────────────┐
│  SUPABASE BACKEND                    │
│  ┌────────────────────────────────┐  │
│  │  Authentication (Auth.users)   │  │
│  └────────────────────────────────┘  │
│  ┌────────────────────────────────┐  │
│  │  PostgreSQL Database           │  │
│  │  - 11 tablas                   │  │
│  │  - RLS activo                  │  │
│  │  - Triggers + Vistas           │  │
│  └────────────────────────────────┘  │
│  ┌────────────────────────────────┐  │
│  │  Row Level Security            │  │
│  │  user_id = auth.uid()          │  │
│  └────────────────────────────────┘  │
└──────────────────────────────────────┘
```

---

## 📞 SOPORTE

### Recursos útiles:

- 📚 **Documentación Supabase:** https://supabase.com/docs
- 🎓 **Tutoriales:** https://supabase.com/docs/guides/getting-started
- 💬 **Discord Supabase:** https://discord.supabase.com
- 📖 **Docs PostgreSQL:** https://www.postgresql.org/docs/

### Logs y debugging:

1. **Frontend:**
   - Abre consola del navegador (F12)
   - Busca errores en la pestaña "Console"

2. **Backend:**
   - Ve a: https://supabase.com/dashboard/project/xzrvfgregsxryxvjhaxp/logs
   - Selecciona "Database" o "Auth" logs

3. **SQL:**
   - Ve a: SQL Editor
   - Ejecuta queries de prueba
   - Verifica que las tablas existan

---

## 🎉 PRÓXIMOS PASOS

Una vez completada la migración:

1. ✅ **Todos tus datos están en la nube**
2. ✅ **Backup automático** (Supabase hace backups diarios)
3. ✅ **Acceso desde cualquier dispositivo**
4. ✅ **Multi-usuario** con seguridad RLS
5. ✅ **Sincronización automática**

**Funcionalidades opcionales a implementar:**

- 📱 Modo offline con sincronización automática
- 📊 Reportes avanzados con las vistas SQL
- 📧 Notificaciones por email (Supabase Auth)
- 🔔 Alertas de stock bajo / productos por vencer
- 📈 Dashboard con gráficos en tiempo real
- 👥 Gestión de múltiples usuarios/roles
- 📤 Exportar reportes a PDF/Excel
- 🔐 Autenticación con Google/Facebook (OAuth)

---

## ✅ ESTADO FINAL

```
✅ Proyecto Supabase:     xzrvfgregsxryxvjhaxp
✅ URL:                   https://xzrvfgregsxryxvjhaxp.supabase.co
✅ Credenciales:          Configuradas
✅ Script SQL:            /supabase_migration.sql
✅ Tipos TypeScript:      Actualizados
✅ Migración:             Herramientas creadas
✅ Documentación:         Completa
```

**Pendiente por tu parte:**
```
⏳ Ejecutar script SQL
⏳ Configurar Authentication
⏳ Crear usuario de prueba
⏳ Probar la aplicación
```

---

**¡Tu sistema está listo para migrar a Supabase!** 🚀

Sigue las instrucciones en **INSTRUCCIONES_MIGRACION.md** para completar el proceso.
