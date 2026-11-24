# 📦 LabGAn
LabGAn es una biblioteca experimental creada con fines educativos para poder trabajar con objetos de la geometría analítica ($\mathbb{R}^2, \mathbb{R}^3$) vistos como un plano (en particular el plano cartesiano) o como un espacio vectorial.
Esta biblioteca se irá desarrollando conforme avanze mi curso de geometría analítica de la universidad, ya que es solo para retomar el conocimiento y generar una biblioteca que ya tenía ganas de hacer desde hace unos años.

## ✨ Características
En la versión 0.2.0.0 de esta biblioteca solo se añaden los tipos de Punto2D, así como las siguientes funciones
- Operaciones de suma y resta de puntos
- Distancias entre puntos y distancias desde el origen
- Tipo de dato Cuadrante que permite localizar puntos en los cuadrantes del plano $\mathbb{R}^2$
- Tipo de dato poligono para crear objetos asociados a puntos, mostrarlos y compararlos

## 🧩 Módulos actuales
- [Geometria.Tipos](src/Geometria/Tipos.hs) contiene la definición de Punto2D, Cuadrante y sus estancias de Show, Eq.
- [Geometria.Punto](src/Geometria/Punto.hs) contiene funciones de comparación, suma, resta, etcétera entre los puntos de $\mathbb{R}^2$
- [Geometria.Poligono](src/Geometria/Poligono.hs) contiene la creación de objetos como triangulos, cuadrilatero y sus instancias de Show y Eq, y una función para calcular perimetros.

## 🖇️ Dependencias
Esta biblioteca esta hecha unicamente con el núcleo de Haskell, por lo que no necesita de bibliotecas externas. Solo será necesario usar el *Prelude* de Haskell.

### 🍵 GHCup
Para evitar problemas con distribuciones con filosofía rolling release como Arch Linux u OpenSUSE Tumbleweed se usará [GHCup](https://www.haskell.org/ghcup/) y cabal para generar el archivo de configuración del proyecto.

- La versión de Haskell y de ghci (el intérprete de Haskell) a usar es la version 9.10.3
- La versión de Cabal a usar es la versión 3.16.1.0

### 🛠️ Instalación
Para instalar esta biblioteca solamente haz git clone sobre este repo y utiliza cabal build (hasta donde sé).
```bash
cabal build
```

## 📲 Ejemplo de uso rápido
Se muestra un ejemplo sobre como sumar 2 puntos y como obtener la distancia entre ellos en $\mathbb{R}^2$.
```haskell
import Geometria

p1 = Punto2D 3 4
p2 = Punto2D 5.0 2

a = Punto2D 3.0 8.0
b = Punto2D 2.0 (-1.0) -- el constructo de un número negativo es (-1) * a = (-a) tanto en el campo de los Reales como en Haskell
c = Punto2D 6.0 (-1.0)
d = Punto2D 1.0 1.0

sumaPuntos2D p1 p2
distanciaPuntos2D p1 p2

triangulito = Triangulo a b c
cuadrilatero = Cuadrilatero a b c d

triangulitoPerimetro = perimetro triangulito
cuadrilateroPerimetro = perimetros cuadrilatero
```

## ⏳ Roadmap
Se puede ver los siguientes objetivos de una manera más detallada en [aquí](ROADMAP.md).
- Los siguientes pasos para la versión 0.3.0.0 es manejar el tipo de dato Poligono como una lista de lados continuos.
- Modulo dedicado a el tipo de dato Vector2D y Vector3D.

## 🤖 Sobre el uso de la IA
Esta biblioteca está constuido $100%$ por humanos. Solo se han hecho preguntas a la IA Gemini en modo Auto, sobre como estructurar el proyecto, ayuda para la generación del archivo [.cabal](LabGAn.cabal) (en configuraciones puntuales) y para pedir recomendaciones sobre como debería de avanzar el proyecto.
Para limpiar los errores y pedir ayuda se utiliza el sitio de [haskell.org](https://www.haskell.org/), [hackage](https://hackage.haskell.org/) y [hoogle](https://hoogle.haskell.org/) para la documentación, explicación y consulta de toda la biblioteca.

## 📜 Licencia
Este proyecto está bajo la licencia [MIT](https://mit-license.org/). Puede ser usada libremente, modificada y distribuible libremente siempre y cuando se mantenga la atribución correspondiente a la biblioteca.

## 🤝 Contribuciones
Las contribuciones son bienvenidas. Para grandes cambios, abre primero un issue para discutir lo que te gustaría mejorar.
