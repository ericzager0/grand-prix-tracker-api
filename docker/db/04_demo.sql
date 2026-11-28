-- Usuario de demo para el entorno local.
-- El UUID es el del usuario en Supabase Auth (claim "sub" del JWT): así, al iniciar sesión
-- en el front local, el backend encuentra su fila en la base local.
-- La contraseña del usuario NO va en el repo: se entrega aparte.
INSERT INTO clientes (id_cliente, nombre, apellido, email, telefono, dni) VALUES
    ('ee238007-ed75-4d2e-9a13-ddc4d0c6e30b', 'Demo', 'Catedra', 'demo@grandprixtracker.test', NULL, NULL)
ON CONFLICT DO NOTHING;

-- Tarjeta guardada de prueba (sin número real: solo token simulado y últimos 4 dígitos).
INSERT INTO metodos_pago (id_metodo, id_cliente, tipo, ultimos_4_digitos, proveedor_token, fecha_expiracion, nombre_titular) VALUES
    ('aaaaaaaa-0000-4000-8000-0000000000d1', 'ee238007-ed75-4d2e-9a13-ddc4d0c6e30b', 'Credito', '4242', 'tok_test_demo_4242', '12/29', 'Demo Catedra')
ON CONFLICT DO NOTHING;
