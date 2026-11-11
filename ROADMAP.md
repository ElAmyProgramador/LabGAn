# Notas de ampliación.

## 🚀 Versión 0.3.0.0 (Vectores R^2)
El objetivo principal de esta actualización es construir las bases del espacio vectorial de $V = R\times R$ para manejar de una forma más algebraica.
- [ ] Añadir el tipo de dato Vector2D, los que están anclados al origen o los que tinen un punto inicial o un punto final
- [ ] Añadir las instancias de clase para el tipo de dato Vector2D.
- [ ] Añadir funciones para el tipo de dato Vector2D como suma, diferencia, norma/magnitud, etcétera.
- [ ] Añadir al Show de Punto2D que se explique que tipo de dato es para evitar mezlcar tipos pues (a, b) == (a, b) pueden dar errores si es que el primero es un punto y le segundo un error. Aunque sean espacios duales.

## Versión 0.5.0.0 (Trigonometria)
- [ ] Usar el tipo de dato Segmento para generar las funciones trigonométricas con ayuda del círculo unitario (o solamente usar las funciones preestablecidas de sin, cos, etcétera).
- [ ] Crear funciones para usar la Trigonometria, como medir por medio de longitudes de Segmento.
- [ ] Crear función para decidir si un n-agono es congruente a otro.
- [ ] Crear función de semejanza para comparar n-agonos por medio de semejanza.
    La instancia de Eq, para Poligono solo verifica si estan en el mismo lugar geométrico.

# Otros o en pausa

## Versión 0.x.1.0 (Segmentos)
- [x] Añadir el tipo de dato Segmento como un objeto con 2 extremos mediante la sintaxis de registro.
- [x] Añadir las instancias de clase para el tipo de dato Segmento.
### posteriores que se iban a meter en la versión
- [ ] Nuevo tipo de dato llamado SegmentoContinuo, al pasarle segmentos que sean continuos se crea el nuevo tipo de Segmento, el cual solo contiene la lista de puntos en donde se unen los segmentos.
- [ ] Añadir la suma de Segmento, donde A + B = (x_1, y_1) -- (x_2, y_2) + (x_3, y_3) -- (x_4, y_4), sea un segmento (x_1, y_1) -- (x_4, y_4) o algo así.
- [ ] Redefinir el tipo de dato Poligono para que sea una lista de lados conectados (continuos) para que en un futuro se puedan pasar transformaciones, rotaciones, reflexiones, traslaciones, escalar, etcétera. Y aprovechar las funciones de orden superior como fmap (para mantener la estructura de Poligono).
- [ ] Usando las listas de lados, poder crear n-agonos de forma recursiva, y permitir la extensión por medio de Poligonos base.
- *Motivo*: Pospuesto temporlmente para aprender mejor el manejo de errores y excepciones de Haskell ('Maybe'/'Either') y la validación estricta de tipos de datos mediante condiciones (constructores inteligentes).
