# 📊 API DE ANÁLISIS FINANCIERO - BACKEND GEPOR+
## Cálculo de Ganancias y Reportes desde el Servidor

**Fecha de Implementación:** 29 de Diciembre de 2024  
**Sistema:** GEPOR+ - Gestión Porcícola Avanzada  
**Backend:** Supabase Edge Functions (Deno + Hono)

---

## 🎯 OBJETIVO

Implementar **lógica de cálculo de ganancias en el backend** para:
- ✅ Generar reportes profesionales desde el servidor
- ✅ Centralizar la lógica de negocio
- ✅ Proporcionar análisis financieros consistentes
- ✅ Permitir acceso a métricas desde cualquier cliente

---

## 📡 RUTAS DISPONIBLES

### **1. Ganancias Totales del Sistema**

**Endpoint:** `GET /make-server-6cbbac0d/analytics/ganancias/:userId`

**Descripción:** Calcula las ganancias totales consolidadas del usuario

**Parámetros:**
- `userId` (path param) - ID del usuario

**Response:**
```json
{
  "success": true,
  "userId": "default_user",
  "timestamp": "2024-12-29T10:30:00.000Z",
  "ingresos": {
    "ventasIndividuales": 150000,
    "ventasLotes": 300000,
    "otros": 50000,
    "total": 500000
  },
  "gastos": {
    "alimentacion": 120000,
    "sanidad": 30000,
    "compras": 80000,
    "comprasLotes": 100000,
    "otros": 20000,
    "total": 350000
  },
  "resultados": {
    "gananciaNeta": 150000,
    "margenGanancia": 30.00,
    "roi": 42.86
  },
  "desglose": {
    "porcentajeAlimentacion": 34.29,
    "porcentajeSanidad": 8.57,
    "porcentajeCompras": 51.43,
    "porcentajeOtros": 5.71
  }
}
```

**Fórmulas Aplicadas:**
```javascript
// INGRESOS
totalIngresos = ventasIndividuales + ventasLotes + ingresosOtros

// GASTOS
totalGastos = alimentacion + sanidad + compras + comprasLotes + otrosEgresos

// RESULTADOS
gananciaNeta = totalIngresos - totalGastos
margenGanancia = (gananciaNeta / totalIngresos) × 100
ROI = (gananciaNeta / totalGastos) × 100

// DESGLOSE DE GASTOS
porcentajeAlimentacion = (alimentacion / totalGastos) × 100
porcentajeSanidad = (sanidad / totalGastos) × 100
// ... etc
```

**Ejemplo de uso:**
```javascript
const response = await fetch(
  `${serverUrl}/analytics/ganancias/default_user`,
  { headers: getAuthHeaders() }
);
const data = await response.json();
console.log('Ganancia Neta:', data.resultados.gananciaNeta);
```

---

### **2. Ganancias por Período (Mensual)**

**Endpoint:** `GET /make-server-6cbbac0d/analytics/ganancias-mensuales/:userId?meses=6`

**Descripción:** Calcula ganancias mes por mes en un período específico

**Parámetros:**
- `userId` (path param) - ID del usuario
- `meses` (query param) - Número de meses hacia atrás (default: 6)

**Response:**
```json
{
  "success": true,
  "userId": "default_user",
  "periodo": "Últimos 6 meses",
  "timestamp": "2024-12-29T10:30:00.000Z",
  "datos": [
    {
      "mes": "Julio 2024",
      "clave": "2024-07",
      "ingresos": 85000.00,
      "egresos": 60000.00,
      "ganancia": 25000.00,
      "margen": 29.41
    },
    {
      "mes": "Agosto 2024",
      "clave": "2024-08",
      "ingresos": 92000.00,
      "egresos": 65000.00,
      "ganancia": 27000.00,
      "margen": 29.35
    },
    // ... más meses
  ],
  "resumen": {
    "ingresosTotal": 540000.00,
    "egresosTotal": 380000.00,
    "gananciaTotal": 160000.00
  }
}
```

**Funcionalidad:**
- ✅ Agrupa transacciones por mes
- ✅ Calcula ingresos y egresos mensuales
- ✅ Determina ganancia mensual
- ✅ Calcula margen de ganancia por mes
- ✅ Proporciona resumen consolidado

**Ejemplo de uso:**
```javascript
// Últimos 12 meses
const response = await fetch(
  `${serverUrl}/analytics/ganancias-mensuales/default_user?meses=12`,
  { headers: getAuthHeaders() }
);
const data = await response.json();

// Crear gráfica con los datos
data.datos.forEach(mes => {
  console.log(`${mes.mes}: $${mes.ganancia}`);
});
```

---

### **3. Rentabilidad por Lotes**

**Endpoint:** `GET /make-server-6cbbac0d/analytics/rentabilidad-lotes/:userId`

**Descripción:** Analiza la rentabilidad individual de cada lote

**Parámetros:**
- `userId` (path param) - ID del usuario

**Response:**
```json
{
  "success": true,
  "userId": "default_user",
  "timestamp": "2024-12-29T10:30:00.000Z",
  "totalLotes": 5,
  "lotes": [
    {
      "loteId": "lote123",
      "nombre": "Lote Enero 2024",
      "estado": "vendido",
      "cantidadInicial": 100,
      "cantidadActual": 0,
      "ingresos": 180000.00,
      "costos": 120000.00,
      "ganancia": 60000.00,
      "roi": 50.00,
      "ventasRealizadas": 3
    },
    {
      "loteId": "lote456",
      "nombre": "Lote Marzo 2024",
      "estado": "activo",
      "cantidadInicial": 80,
      "cantidadActual": 75,
      "ingresos": 45000.00,
      "costos": 60000.00,
      "ganancia": -15000.00,
      "roi": -25.00,
      "ventasRealizadas": 1
    }
  ],
  "resumen": {
    "ingresosTotal": 650000.00,
    "costosTotal": 450000.00,
    "gananciaTotal": 200000.00,
    "roiPromedio": 35.50
  }
}
```

**Funcionalidad:**
- ✅ Calcula ingresos por lote (ventas)
- ✅ Suma costos por lote (compras + movimientos)
- ✅ Determina ganancia neta por lote
- ✅ Calcula ROI individual
- ✅ Ordena lotes por rentabilidad (mejor a peor)
- ✅ Proporciona resumen global

**Ejemplo de uso:**
```javascript
const response = await fetch(
  `${serverUrl}/analytics/rentabilidad-lotes/default_user`,
  { headers: getAuthHeaders() }
);
const data = await response.json();

// Identificar el lote más rentable
const mejorLote = data.lotes[0];
console.log('Lote más rentable:', mejorLote.nombre);
console.log('ROI:', mejorLote.roi + '%');

// Identificar lotes con pérdidas
const lotesPerdidas = data.lotes.filter(l => l.ganancia < 0);
console.log('Lotes con pérdidas:', lotesPerdidas.length);
```

---

### **4. Reporte Financiero Completo**

**Endpoint:** `GET /make-server-6cbbac0d/analytics/reporte-completo/:userId`

**Descripción:** Genera un reporte financiero consolidado con todas las métricas

**Parámetros:**
- `userId` (path param) - ID del usuario

**Response:**
```json
{
  "success": true,
  "userId": "default_user",
  "timestamp": "2024-12-29T10:30:00.000Z",
  "reporte": {
    "inventario": {
      "animalesActivos": 250,
      "animalesVendidos": 180,
      "animalesMuertos": 15,
      "lotesActivos": 4,
      "lotesVendidos": 8
    },
    "ingresos": {
      "ventasIndividuales": 320000.00,
      "ventasLotes": 480000.00,
      "otros": 50000.00,
      "total": 850000.00
    },
    "gastos": {
      "alimentacion": 280000.00,
      "sanidad": 65000.00,
      "comprasIndividuales": 120000.00,
      "comprasLotes": 200000.00,
      "otros": 35000.00,
      "total": 700000.00
    },
    "resultados": {
      "gananciaNeta": 150000.00,
      "margenGanancia": 17.65,
      "promedioVentaPorAnimal": 1777.78,
      "costoPorAnimalActivo": 2800.00
    },
    "transacciones": {
      "totalVentas": 85,
      "totalCompras": 42,
      "totalTratamientos": 156,
      "totalAlimentaciones": 320
    }
  }
}
```

**Métricas Incluidas:**
- ✅ **Inventario:** Estado actual de animales y lotes
- ✅ **Ingresos:** Desglose completo de fuentes de ingreso
- ✅ **Gastos:** Desglose completo de costos operativos
- ✅ **Resultados:** Métricas financieras clave
- ✅ **Transacciones:** Volumen de operaciones

**Ejemplo de uso:**
```javascript
const response = await fetch(
  `${serverUrl}/analytics/reporte-completo/default_user`,
  { headers: getAuthHeaders() }
);
const data = await response.json();

// Generar PDF o Excel con estos datos
generarPDF(data.reporte);

// Mostrar KPIs en dashboard
mostrarKPI('Ganancia Neta', data.reporte.resultados.gananciaNeta);
mostrarKPI('Margen', data.reporte.resultados.margenGanancia + '%');
```

---

## 🔐 SEGURIDAD

### **Autenticación:**
```javascript
const headers = {
  'Authorization': `Bearer ${publicAnonKey}`,
  'Content-Type': 'application/json'
};
```

### **Aislamiento de Datos:**
- Cada usuario tiene su propia clave: `porcicola_data_${userId}`
- Los datos están completamente separados por usuario
- No hay riesgo de filtración entre usuarios

---

## 📊 FÓRMULAS DE NEGOCIO

### **⚠️ IMPORTANTE: REDONDEO DE DECIMALES**
**Todos los valores numéricos están redondeados a exactamente 2 decimales** usando:
```javascript
Number(valor.toFixed(2))
```

Esto garantiza:
- ✅ Consistencia en los reportes
- ✅ Precisión financiera estándar
- ✅ Compatibilidad con sistemas contables
- ✅ Mejor presentación visual

### **1. INGRESOS TOTALES**
```
totalIngresos = 
  + ventasAnimalesIndividuales
  + ventasLotes
  + ingresosFinancieros (tipo = 'ingreso')
```

### **2. GASTOS TOTALES**
```
totalGastos = 
  + costosAlimentacion
  + costosSanidad (tratamientos)
  + comprasIndividuales
  + comprasLotes
  + egresosFinancieros (tipo = 'egreso')
```

### **3. GANANCIA NETA**
```
gananciaNeta = totalIngresos - totalGastos
```

### **4. MARGEN DE GANANCIA**
```
margenGanancia = (gananciaNeta / totalIngresos) × 100

Interpretación:
- > 30% : Excelente
- 20-30% : Muy bueno
- 10-20% : Bueno
- 5-10%  : Aceptable
- < 5%   : Bajo
- < 0%   : Pérdidas
```

### **5. ROI (Return on Investment)**
```
ROI = (gananciaNeta / totalGastos) × 100

Interpretación:
- > 50%  : Excelente rentabilidad
- 30-50% : Muy buena rentabilidad
- 15-30% : Buena rentabilidad
- 5-15%  : Rentabilidad moderada
- < 5%   : Baja rentabilidad
- < 0%   : Pérdidas
```

### **6. PROMEDIO DE VENTA POR ANIMAL**
```
promedioVenta = ingresosVentasIndividuales / animalesVendidos
```

### **7. COSTO POR ANIMAL ACTIVO**
```
costoPorAnimal = totalGastos / animalesActivos
```

---

## 🎨 CASOS DE USO

### **Caso 1: Dashboard Ejecutivo**
```javascript
// Obtener KPIs principales
const ganancias = await fetch(`${serverUrl}/analytics/ganancias/${userId}`);
const data = await ganancias.json();

document.getElementById('ganancia').textContent = 
  `$${data.resultados.gananciaNeta.toLocaleString()}`;
document.getElementById('margen').textContent = 
  `${data.resultados.margenGanancia}%`;
document.getElementById('roi').textContent = 
  `${data.resultados.roi}%`;
```

### **Caso 2: Análisis de Tendencias**
```javascript
// Gráfica de ganancias mensuales
const mensuales = await fetch(
  `${serverUrl}/analytics/ganancias-mensuales/${userId}?meses=12`
);
const data = await mensuales.json();

// Usar con Recharts o Chart.js
const chartData = data.datos.map(m => ({
  x: m.mes,
  y: m.ganancia
}));
```

### **Caso 3: Optimización de Lotes**
```javascript
// Identificar lotes menos rentables
const rentabilidad = await fetch(
  `${serverUrl}/analytics/rentabilidad-lotes/${userId}`
);
const data = await rentabilidad.json();

// Lotes con ROI negativo
const lotesProblematicos = data.lotes.filter(l => l.roi < 0);
console.log('Revisar estos lotes:', lotesProblematicos);
```

### **Caso 4: Exportación de Reportes**
```javascript
// Obtener reporte completo para PDF/Excel
const reporte = await fetch(
  `${serverUrl}/analytics/reporte-completo/${userId}`
);
const data = await reporte.json();

// Generar PDF con jsPDF
const pdf = new jsPDF();
pdf.text(`Reporte Financiero - ${data.timestamp}`, 10, 10);
pdf.text(`Ganancia Neta: $${data.reporte.resultados.gananciaNeta}`, 10, 20);
// ... más contenido
pdf.save('reporte-financiero.pdf');
```

---

## 🔍 MANEJO DE ERRORES

### **Error 400 - Parámetros Faltantes**
```json
{
  "error": "userId es requerido"
}
```

### **Error 404 - Usuario Sin Datos**
```json
{
  "error": "No hay datos para este usuario",
  "userId": "user123"
}
```

### **Error 500 - Error del Servidor**
```json
{
  "error": "Error al calcular ganancias",
  "details": "Mensaje de error técnico"
}
```

---

## 📈 VENTAJAS DEL CÁLCULO EN BACKEND

### **✅ Consistencia**
- Todas las aplicaciones usan las mismas fórmulas
- No hay discrepancias entre web, móvil, etc.

### **✅ Mantenibilidad**
- Cambiar una fórmula: actualizar solo el backend
- No requiere actualizar múltiples clientes

### **✅ Performance**
- Cálculos pesados en el servidor
- Frontend recibe solo resultados

### **✅ Seguridad**
- Lógica de negocio protegida
- No se expone en el código del cliente

### **✅ Escalabilidad**
- Agregar nuevas métricas sin afectar frontend
- Versionado de API fácil

---

## 🚀 PRÓXIMAS MEJORAS SUGERIDAS

### **1. Análisis Comparativo**
```
GET /analytics/comparar-periodos/:userId?periodo1=2024-01&periodo2=2024-02
```
Compara métricas entre dos períodos

### **2. Proyecciones**
```
GET /analytics/proyeccion/:userId?meses=6
```
Proyecta ganancias futuras basándose en tendencias

### **3. Análisis por Granja**
```
GET /analytics/rentabilidad-granjas/:userId
```
Compara rentabilidad entre diferentes granjas

### **4. Alertas Automáticas**
```
GET /analytics/alertas/:userId
```
Identifica problemas financieros automáticamente
- Lotes con ROI negativo
- Meses con pérdidas
- Gastos anormalmente altos

### **5. Exportación de Reportes**
```
GET /analytics/export/:userId?formato=pdf
```
Genera reportes en PDF o Excel desde el servidor

---

## 📚 RECURSOS ADICIONALES

### **Archivos Relacionados:**
- `/supabase/functions/server/index.tsx` - Implementación de las rutas
- `/src/utils/supabase-client.ts` - Cliente para llamar al backend
- `/src/app/context/DataContextExtended.tsx` - Contexto con sincronización

### **Documentación:**
- `/MIGRACION_SUPABASE_COMPLETADA.md` - Migración a la nube
- `/CORRECCIONES_COMPLETADAS.md` - Historial de correcciones

---

## 🎯 CONCLUSIÓN

✅ **SISTEMA DE ANÁLISIS FINANCIERO COMPLETO IMPLEMENTADO**

El backend ahora proporciona:
- 4 rutas de análisis profesionales
- Cálculos consistentes y precisos
- Reportes listos para exportar
- Métricas clave del negocio (ROI, margen, etc.)

**LISTO PARA USAR EN PRODUCCIÓN** 🚀