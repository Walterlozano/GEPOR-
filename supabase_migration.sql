-- =====================================================
-- SISTEMA PORCÍCOLA - SCRIPT DE MIGRACIÓN COMPLETO
-- =====================================================
-- Ejecutar este script en: SQL Editor de Supabase
-- https://supabase.com/dashboard/project/xzrvfgregsxryxvjhaxp/sql
-- =====================================================

-- Habilitar extensiones necesarias
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- 1. TABLA: GRANJAS
-- =====================================================
CREATE TABLE IF NOT EXISTS granjas (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  nombre VARCHAR(255) NOT NULL,
  ubicacion TEXT,
  capacidad INTEGER,
  encargado VARCHAR(255),
  telefono VARCHAR(50),
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para granjas
CREATE INDEX IF NOT EXISTS idx_granjas_user_id ON granjas(user_id);
CREATE INDEX IF NOT EXISTS idx_granjas_nombre ON granjas(nombre);

-- =====================================================
-- 2. TABLA: ANIMALES (Reproductores individuales)
-- =====================================================
CREATE TABLE IF NOT EXISTS animales (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  arete VARCHAR(100) NOT NULL,
  tipo VARCHAR(50) NOT NULL,
  raza VARCHAR(100),
  sexo VARCHAR(20) NOT NULL,
  fecha_nacimiento DATE,
  peso_actual DECIMAL(10,2),
  estado VARCHAR(50) NOT NULL DEFAULT 'activo',
  granja_id UUID REFERENCES granjas(id) ON DELETE SET NULL,
  corral VARCHAR(100),
  madre_arete VARCHAR(100),
  padre_arete VARCHAR(100),
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, arete)
);

-- Índices para animales
CREATE INDEX IF NOT EXISTS idx_animales_user_id ON animales(user_id);
CREATE INDEX IF NOT EXISTS idx_animales_arete ON animales(arete);
CREATE INDEX IF NOT EXISTS idx_animales_tipo ON animales(tipo);
CREATE INDEX IF NOT EXISTS idx_animales_estado ON animales(estado);
CREATE INDEX IF NOT EXISTS idx_animales_granja_id ON animales(granja_id);

-- =====================================================
-- 3. TABLA: LOTES (Lechones, Crecimiento, Engorde)
-- =====================================================
CREATE TABLE IF NOT EXISTS lotes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  nombre VARCHAR(255) NOT NULL,
  tipo VARCHAR(50) NOT NULL,
  cantidad_inicial INTEGER NOT NULL,
  cantidad_actual INTEGER NOT NULL,
  fecha_inicio DATE NOT NULL,
  peso_promedio DECIMAL(10,2),
  edad_promedio_dias INTEGER,
  granja_id UUID REFERENCES granjas(id) ON DELETE SET NULL,
  corral VARCHAR(100),
  estado VARCHAR(50) NOT NULL DEFAULT 'activo',
  observaciones TEXT,
  animales_ids TEXT[],
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para lotes
CREATE INDEX IF NOT EXISTS idx_lotes_user_id ON lotes(user_id);
CREATE INDEX IF NOT EXISTS idx_lotes_tipo ON lotes(tipo);
CREATE INDEX IF NOT EXISTS idx_lotes_estado ON lotes(estado);
CREATE INDEX IF NOT EXISTS idx_lotes_granja_id ON lotes(granja_id);
CREATE INDEX IF NOT EXISTS idx_lotes_fecha_inicio ON lotes(fecha_inicio);

-- =====================================================
-- 4. TABLA: REPRODUCCIONES
-- =====================================================
CREATE TABLE IF NOT EXISTS reproducciones (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  cerda_arete VARCHAR(100) NOT NULL,
  verraco_arete VARCHAR(100) NOT NULL,
  fecha_monta DATE NOT NULL,
  tipo_monta VARCHAR(50) NOT NULL,
  fecha_parto_estimada DATE,
  fecha_parto_real DATE,
  lechones_nacidos_vivos INTEGER,
  lechones_nacidos_muertos INTEGER,
  lechones_destetados INTEGER,
  peso_promedio_destete DECIMAL(10,2),
  estado VARCHAR(50) NOT NULL DEFAULT 'gestacion',
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para reproducciones
CREATE INDEX IF NOT EXISTS idx_reproducciones_user_id ON reproducciones(user_id);
CREATE INDEX IF NOT EXISTS idx_reproducciones_cerda ON reproducciones(cerda_arete);
CREATE INDEX IF NOT EXISTS idx_reproducciones_verraco ON reproducciones(verraco_arete);
CREATE INDEX IF NOT EXISTS idx_reproducciones_fecha_monta ON reproducciones(fecha_monta);
CREATE INDEX IF NOT EXISTS idx_reproducciones_estado ON reproducciones(estado);

-- =====================================================
-- 5. TABLA: TRATAMIENTOS (Sanidad - Individual y Lotes)
-- =====================================================
CREATE TABLE IF NOT EXISTS tratamientos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  tipo VARCHAR(50) NOT NULL,
  fecha DATE NOT NULL,
  animal_arete VARCHAR(100),
  lote_id UUID REFERENCES lotes(id) ON DELETE SET NULL,
  producto VARCHAR(255) NOT NULL,
  dosis VARCHAR(100),
  via_administracion VARCHAR(100),
  veterinario VARCHAR(255),
  diagnostico TEXT,
  tratamiento_realizado TEXT,
  costo DECIMAL(10,2) DEFAULT 0,
  proximo_tratamiento DATE,
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  CHECK (animal_arete IS NOT NULL OR lote_id IS NOT NULL)
);

-- Índices para tratamientos
CREATE INDEX IF NOT EXISTS idx_tratamientos_user_id ON tratamientos(user_id);
CREATE INDEX IF NOT EXISTS idx_tratamientos_fecha ON tratamientos(fecha);
CREATE INDEX IF NOT EXISTS idx_tratamientos_animal ON tratamientos(animal_arete);
CREATE INDEX IF NOT EXISTS idx_tratamientos_lote ON tratamientos(lote_id);
CREATE INDEX IF NOT EXISTS idx_tratamientos_tipo ON tratamientos(tipo);

-- =====================================================
-- 6. TABLA: ALIMENTACIÓN (Individual y Lotes)
-- =====================================================
CREATE TABLE IF NOT EXISTS alimentacion (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  fecha DATE NOT NULL,
  animal_arete VARCHAR(100),
  lote_id UUID REFERENCES lotes(id) ON DELETE SET NULL,
  granja_id UUID REFERENCES granjas(id) ON DELETE SET NULL,
  tipo_alimento VARCHAR(255) NOT NULL,
  cantidad_kg DECIMAL(10,2) NOT NULL,
  costo_unitario DECIMAL(10,2),
  costo_total DECIMAL(10,2),
  proveedor VARCHAR(255),
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para alimentación
CREATE INDEX IF NOT EXISTS idx_alimentacion_user_id ON alimentacion(user_id);
CREATE INDEX IF NOT EXISTS idx_alimentacion_fecha ON alimentacion(fecha);
CREATE INDEX IF NOT EXISTS idx_alimentacion_animal ON alimentacion(animal_arete);
CREATE INDEX IF NOT EXISTS idx_alimentacion_lote ON alimentacion(lote_id);
CREATE INDEX IF NOT EXISTS idx_alimentacion_granja ON alimentacion(granja_id);

-- =====================================================
-- 7. TABLA: INVENTARIOS
-- =====================================================
CREATE TABLE IF NOT EXISTS inventarios (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  categoria VARCHAR(50) NOT NULL,
  nombre VARCHAR(255) NOT NULL,
  cantidad DECIMAL(10,2) NOT NULL,
  unidad VARCHAR(50) NOT NULL,
  costo_unitario DECIMAL(10,2),
  costo_total DECIMAL(10,2),
  ubicacion VARCHAR(255),
  proveedor VARCHAR(255),
  fecha_ingreso DATE,
  fecha_vencimiento DATE,
  lote_proveedor VARCHAR(100),
  stock_minimo DECIMAL(10,2),
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para inventarios
CREATE INDEX IF NOT EXISTS idx_inventarios_user_id ON inventarios(user_id);
CREATE INDEX IF NOT EXISTS idx_inventarios_categoria ON inventarios(categoria);
CREATE INDEX IF NOT EXISTS idx_inventarios_nombre ON inventarios(nombre);
CREATE INDEX IF NOT EXISTS idx_inventarios_fecha_vencimiento ON inventarios(fecha_vencimiento);

-- =====================================================
-- 8. TABLA: COMPRAS
-- =====================================================
CREATE TABLE IF NOT EXISTS compras (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  fecha DATE NOT NULL,
  categoria VARCHAR(50) NOT NULL,
  concepto VARCHAR(255) NOT NULL,
  cantidad DECIMAL(10,2),
  precio_unitario DECIMAL(10,2),
  total DECIMAL(10,2) NOT NULL,
  proveedor VARCHAR(255),
  metodo_pago VARCHAR(50),
  referencia VARCHAR(100),
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para compras
CREATE INDEX IF NOT EXISTS idx_compras_user_id ON compras(user_id);
CREATE INDEX IF NOT EXISTS idx_compras_fecha ON compras(fecha);
CREATE INDEX IF NOT EXISTS idx_compras_categoria ON compras(categoria);
CREATE INDEX IF NOT EXISTS idx_compras_proveedor ON compras(proveedor);

-- =====================================================
-- 9. TABLA: VENTAS
-- =====================================================
CREATE TABLE IF NOT EXISTS ventas (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  fecha DATE NOT NULL,
  tipo VARCHAR(50) NOT NULL,
  cantidad INTEGER,
  peso_total DECIMAL(10,2),
  precio_kg DECIMAL(10,2),
  total DECIMAL(10,2) NOT NULL,
  cliente VARCHAR(255),
  metodo_pago VARCHAR(50),
  referencia VARCHAR(100),
  animales_vendidos TEXT[],
  lote_id UUID REFERENCES lotes(id) ON DELETE SET NULL,
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para ventas
CREATE INDEX IF NOT EXISTS idx_ventas_user_id ON ventas(user_id);
CREATE INDEX IF NOT EXISTS idx_ventas_fecha ON ventas(fecha);
CREATE INDEX IF NOT EXISTS idx_ventas_tipo ON ventas(tipo);
CREATE INDEX IF NOT EXISTS idx_ventas_cliente ON ventas(cliente);
CREATE INDEX IF NOT EXISTS idx_ventas_lote ON ventas(lote_id);

-- =====================================================
-- 10. TABLA: FINANZAS (Resumen)
-- =====================================================
CREATE TABLE IF NOT EXISTS finanzas (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  fecha DATE NOT NULL,
  tipo VARCHAR(20) NOT NULL,
  categoria VARCHAR(50) NOT NULL,
  concepto VARCHAR(255) NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  referencia_tabla VARCHAR(50),
  referencia_id UUID,
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para finanzas
CREATE INDEX IF NOT EXISTS idx_finanzas_user_id ON finanzas(user_id);
CREATE INDEX IF NOT EXISTS idx_finanzas_fecha ON finanzas(fecha);
CREATE INDEX IF NOT EXISTS idx_finanzas_tipo ON finanzas(tipo);
CREATE INDEX IF NOT EXISTS idx_finanzas_categoria ON finanzas(categoria);

-- =====================================================
-- 11. TABLA: USUARIOS (perfil extendido)
-- =====================================================
CREATE TABLE IF NOT EXISTS usuarios (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255) NOT NULL UNIQUE,
  nombre VARCHAR(255) NOT NULL,
  rol VARCHAR(50) NOT NULL DEFAULT 'operario',
  activo BOOLEAN DEFAULT TRUE,
  fecha_creacion TIMESTAMPTZ DEFAULT NOW(),
  ultimo_acceso TIMESTAMPTZ,
  preferencias JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Índices para usuarios
CREATE INDEX IF NOT EXISTS idx_usuarios_email ON usuarios(email);
CREATE INDEX IF NOT EXISTS idx_usuarios_rol ON usuarios(rol);

-- =====================================================
-- FUNCIONES PARA UPDATED_AT AUTOMÁTICO
-- =====================================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Aplicar trigger a todas las tablas
DROP TRIGGER IF EXISTS update_granjas_updated_at ON granjas;
CREATE TRIGGER update_granjas_updated_at BEFORE UPDATE ON granjas
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_animales_updated_at ON animales;
CREATE TRIGGER update_animales_updated_at BEFORE UPDATE ON animales
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_lotes_updated_at ON lotes;
CREATE TRIGGER update_lotes_updated_at BEFORE UPDATE ON lotes
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_reproducciones_updated_at ON reproducciones;
CREATE TRIGGER update_reproducciones_updated_at BEFORE UPDATE ON reproducciones
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_tratamientos_updated_at ON tratamientos;
CREATE TRIGGER update_tratamientos_updated_at BEFORE UPDATE ON tratamientos
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_alimentacion_updated_at ON alimentacion;
CREATE TRIGGER update_alimentacion_updated_at BEFORE UPDATE ON alimentacion
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_inventarios_updated_at ON inventarios;
CREATE TRIGGER update_inventarios_updated_at BEFORE UPDATE ON inventarios
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_compras_updated_at ON compras;
CREATE TRIGGER update_compras_updated_at BEFORE UPDATE ON compras
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_ventas_updated_at ON ventas;
CREATE TRIGGER update_ventas_updated_at BEFORE UPDATE ON ventas
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_finanzas_updated_at ON finanzas;
CREATE TRIGGER update_finanzas_updated_at BEFORE UPDATE ON finanzas
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_usuarios_updated_at ON usuarios;
CREATE TRIGGER update_usuarios_updated_at BEFORE UPDATE ON usuarios
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- ROW LEVEL SECURITY (RLS)
-- =====================================================

-- Habilitar RLS en todas las tablas
ALTER TABLE granjas ENABLE ROW LEVEL SECURITY;
ALTER TABLE animales ENABLE ROW LEVEL SECURITY;
ALTER TABLE lotes ENABLE ROW LEVEL SECURITY;
ALTER TABLE reproducciones ENABLE ROW LEVEL SECURITY;
ALTER TABLE tratamientos ENABLE ROW LEVEL SECURITY;
ALTER TABLE alimentacion ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventarios ENABLE ROW LEVEL SECURITY;
ALTER TABLE compras ENABLE ROW LEVEL SECURITY;
ALTER TABLE ventas ENABLE ROW LEVEL SECURITY;
ALTER TABLE finanzas ENABLE ROW LEVEL SECURITY;
ALTER TABLE usuarios ENABLE ROW LEVEL SECURITY;

-- Políticas: Cada usuario solo ve sus propios datos

-- GRANJAS
DROP POLICY IF EXISTS "Users can view own granjas" ON granjas;
CREATE POLICY "Users can view own granjas" ON granjas
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own granjas" ON granjas;
CREATE POLICY "Users can insert own granjas" ON granjas
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own granjas" ON granjas;
CREATE POLICY "Users can update own granjas" ON granjas
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own granjas" ON granjas;
CREATE POLICY "Users can delete own granjas" ON granjas
  FOR DELETE USING (auth.uid() = user_id);

-- ANIMALES
DROP POLICY IF EXISTS "Users can view own animales" ON animales;
CREATE POLICY "Users can view own animales" ON animales
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own animales" ON animales;
CREATE POLICY "Users can insert own animales" ON animales
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own animales" ON animales;
CREATE POLICY "Users can update own animales" ON animales
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own animales" ON animales;
CREATE POLICY "Users can delete own animales" ON animales
  FOR DELETE USING (auth.uid() = user_id);

-- LOTES
DROP POLICY IF EXISTS "Users can view own lotes" ON lotes;
CREATE POLICY "Users can view own lotes" ON lotes
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own lotes" ON lotes;
CREATE POLICY "Users can insert own lotes" ON lotes
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own lotes" ON lotes;
CREATE POLICY "Users can update own lotes" ON lotes
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own lotes" ON lotes;
CREATE POLICY "Users can delete own lotes" ON lotes
  FOR DELETE USING (auth.uid() = user_id);

-- REPRODUCCIONES
DROP POLICY IF EXISTS "Users can view own reproducciones" ON reproducciones;
CREATE POLICY "Users can view own reproducciones" ON reproducciones
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own reproducciones" ON reproducciones;
CREATE POLICY "Users can insert own reproducciones" ON reproducciones
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own reproducciones" ON reproducciones;
CREATE POLICY "Users can update own reproducciones" ON reproducciones
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own reproducciones" ON reproducciones;
CREATE POLICY "Users can delete own reproducciones" ON reproducciones
  FOR DELETE USING (auth.uid() = user_id);

-- TRATAMIENTOS
DROP POLICY IF EXISTS "Users can view own tratamientos" ON tratamientos;
CREATE POLICY "Users can view own tratamientos" ON tratamientos
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own tratamientos" ON tratamientos;
CREATE POLICY "Users can insert own tratamientos" ON tratamientos
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own tratamientos" ON tratamientos;
CREATE POLICY "Users can update own tratamientos" ON tratamientos
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own tratamientos" ON tratamientos;
CREATE POLICY "Users can delete own tratamientos" ON tratamientos
  FOR DELETE USING (auth.uid() = user_id);

-- ALIMENTACION
DROP POLICY IF EXISTS "Users can view own alimentacion" ON alimentacion;
CREATE POLICY "Users can view own alimentacion" ON alimentacion
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own alimentacion" ON alimentacion;
CREATE POLICY "Users can insert own alimentacion" ON alimentacion
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own alimentacion" ON alimentacion;
CREATE POLICY "Users can update own alimentacion" ON alimentacion
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own alimentacion" ON alimentacion;
CREATE POLICY "Users can delete own alimentacion" ON alimentacion
  FOR DELETE USING (auth.uid() = user_id);

-- INVENTARIOS
DROP POLICY IF EXISTS "Users can view own inventarios" ON inventarios;
CREATE POLICY "Users can view own inventarios" ON inventarios
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own inventarios" ON inventarios;
CREATE POLICY "Users can insert own inventarios" ON inventarios
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own inventarios" ON inventarios;
CREATE POLICY "Users can update own inventarios" ON inventarios
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own inventarios" ON inventarios;
CREATE POLICY "Users can delete own inventarios" ON inventarios
  FOR DELETE USING (auth.uid() = user_id);

-- COMPRAS
DROP POLICY IF EXISTS "Users can view own compras" ON compras;
CREATE POLICY "Users can view own compras" ON compras
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own compras" ON compras;
CREATE POLICY "Users can insert own compras" ON compras
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own compras" ON compras;
CREATE POLICY "Users can update own compras" ON compras
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own compras" ON compras;
CREATE POLICY "Users can delete own compras" ON compras
  FOR DELETE USING (auth.uid() = user_id);

-- VENTAS
DROP POLICY IF EXISTS "Users can view own ventas" ON ventas;
CREATE POLICY "Users can view own ventas" ON ventas
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own ventas" ON ventas;
CREATE POLICY "Users can insert own ventas" ON ventas
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own ventas" ON ventas;
CREATE POLICY "Users can update own ventas" ON ventas
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own ventas" ON ventas;
CREATE POLICY "Users can delete own ventas" ON ventas
  FOR DELETE USING (auth.uid() = user_id);

-- FINANZAS
DROP POLICY IF EXISTS "Users can view own finanzas" ON finanzas;
CREATE POLICY "Users can view own finanzas" ON finanzas
  FOR SELECT USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can insert own finanzas" ON finanzas;
CREATE POLICY "Users can insert own finanzas" ON finanzas
  FOR INSERT WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own finanzas" ON finanzas;
CREATE POLICY "Users can update own finanzas" ON finanzas
  FOR UPDATE USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own finanzas" ON finanzas;
CREATE POLICY "Users can delete own finanzas" ON finanzas
  FOR DELETE USING (auth.uid() = user_id);

-- USUARIOS
DROP POLICY IF EXISTS "Users can view own profile" ON usuarios;
CREATE POLICY "Users can view own profile" ON usuarios
  FOR SELECT USING (auth.uid() = id);

DROP POLICY IF EXISTS "Users can update own profile" ON usuarios;
CREATE POLICY "Users can update own profile" ON usuarios
  FOR UPDATE USING (auth.uid() = id);

-- =====================================================
-- FUNCIÓN PARA CREAR PERFIL AUTOMÁTICAMENTE AL REGISTRARSE
-- =====================================================
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.usuarios (id, email, nombre, rol)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'nombre', NEW.email),
    COALESCE(NEW.raw_user_meta_data->>'rol', 'operario')
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger para crear perfil automáticamente
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- =====================================================
-- VISTAS ÚTILES (OPCIONAL)
-- =====================================================

-- Vista: Inventario con alertas de stock bajo
CREATE OR REPLACE VIEW inventario_alertas AS
SELECT 
  i.*,
  CASE 
    WHEN i.stock_minimo IS NOT NULL AND i.cantidad <= i.stock_minimo THEN 'CRITICO'
    WHEN i.stock_minimo IS NOT NULL AND i.cantidad <= (i.stock_minimo * 1.5) THEN 'BAJO'
    ELSE 'NORMAL'
  END as alerta_stock,
  CASE
    WHEN i.fecha_vencimiento IS NOT NULL AND i.fecha_vencimiento <= CURRENT_DATE THEN 'VENCIDO'
    WHEN i.fecha_vencimiento IS NOT NULL AND i.fecha_vencimiento <= CURRENT_DATE + INTERVAL '30 days' THEN 'POR_VENCER'
    ELSE 'VIGENTE'
  END as estado_vencimiento
FROM inventarios i;

-- Vista: Resumen de ventas por mes
CREATE OR REPLACE VIEW ventas_mensuales AS
SELECT 
  user_id,
  DATE_TRUNC('month', fecha) as mes,
  COUNT(*) as total_ventas,
  SUM(cantidad) as total_animales,
  SUM(peso_total) as peso_total_kg,
  SUM(total) as ingresos_totales,
  AVG(precio_kg) as precio_promedio_kg
FROM ventas
GROUP BY user_id, DATE_TRUNC('month', fecha);

-- Vista: Resumen de compras por mes
CREATE OR REPLACE VIEW compras_mensuales AS
SELECT 
  user_id,
  DATE_TRUNC('month', fecha) as mes,
  categoria,
  COUNT(*) as total_compras,
  SUM(total) as gasto_total
FROM compras
GROUP BY user_id, DATE_TRUNC('month', fecha), categoria;

-- Vista: Estado reproductivo actual
CREATE OR REPLACE VIEW estado_reproductivo AS
SELECT 
  user_id,
  estado,
  COUNT(*) as cantidad,
  AVG(fecha_parto_estimada - fecha_monta) as dias_gestacion_promedio
FROM reproducciones
WHERE estado IN ('gestacion', 'parto')
GROUP BY user_id, estado;

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================

-- Mensaje de confirmación
DO $$
BEGIN
  RAISE NOTICE '✅ MIGRACIÓN COMPLETADA EXITOSAMENTE';
  RAISE NOTICE '✅ Tablas creadas: 11';
  RAISE NOTICE '✅ Índices creados';
  RAISE NOTICE '✅ RLS habilitado';
  RAISE NOTICE '✅ Triggers configurados';
  RAISE NOTICE '✅ Vistas creadas';
  RAISE NOTICE '';
  RAISE NOTICE '📋 PRÓXIMOS PASOS:';
  RAISE NOTICE '1. Verificar que todas las tablas estén creadas';
  RAISE NOTICE '2. Crear un usuario de prueba en Authentication';
  RAISE NOTICE '3. Probar insertar datos desde la aplicación';
END $$;
