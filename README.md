# 📦 LabGAn
LabGAn es una biblioteca experimental creada con fines educativos para poder trabajar con objetos de la geometría analítica ($\mathbb{R}^2, \mathbb{R}^3$) vistos como un plano (en particular el plano cartesiano) o como un espacio vectorial y para que aprenda a desarrollar una biblioteca funcional escrita con Haskell.
Esta biblioteca se irá desarrollando conforme avanze mi curso de geometría analítica de la universidad, ya que es solo para retomar el conocimiento y generar una biblioteca que ya tenía ganas de hacer desde hace unos años.

## ✨ Características
En la versión 0.3.0.0 de esta biblioteca se añade el tipo de dato Vector en el nuevo módulo EspVect (Espacio Vectorial, así es, soy mucho más listo y creativo que tu 🤓) junto a funciones para poder trabajar con ellos y por primera vez un manejo propio de errores con [Either](https://hackage-content.haskell.org/package/base-4.22.1.0/docs/Data-Either.html) en lugar de [Maybe](https://wiki.haskell.org/Maybe) para poder explicar al detalle que error ocurre. Con el tiempo espero hacer ese manejo de errores mucho mejor, antes solo podía usar Maybe, ahora intentaré a aprender el diseño y manejo de errores:) .
- Operaciones binarias entre vectores como suma, sustracción y producto punto.
- Operación de múltiplicación por escalar.
- Operación unaria de magnitud del vector.
- Tipos de dato de errores.

## 🧩 Módulos actuales
- Geometría 📐
    En este módulo se definen los objetos matemáticos con los que trabajaremos, tales como Punto2D, Segmento, entre otros.
    - [Geometria.Tipos](src/Geometria/Tipos.hs) contiene la definición de Punto2D, Cuadrante y sus estancias de Show y Eq hechas a mano.
    - [Geometria.Punto](src/Geometria/Punto.hs) contiene funciones de comparación, suma, resta, etcétera entre los puntos de $\mathbb{R}^2$
    - [Geometria.Poligono](src/Geometria/Poligono.hs) contiene la creación de objetos como triangulos, cuadrilatero y sus instancias de Show y Eq, y una función para calcular perimetros. Este módulo tendrá cambios a lo largo del tiempo.
    - [Geometria.Segmento](src/Geometria/Segmento.hs) contiene las funciones básicas para trabajar con segmentos de rectas.
- EspVect ↗️
    En este módulo se definen los vectores tanto de $\mathbb{R}^2$ y $\mathbb{R}^3$ y algunas funciones simples para trabajar con ellos.
    - [EspVect.Vector](src/EspVect/Vector.hs) contiene las definiciones de los tipos de Vector (Vector2D y Vector3D), y sus instancias de Show y Eq hechas a mano.
    -[EspVect.errores](src/EspVect/Errores.hs) contiene los tipos de errores que se pueden producir a la hora de operar vectores, esto buscando aprender sobre el uso del tipo [Either](https://hackage-content.haskell.org/package/base-4.22.1.0/docs/Data-Either.html), con ello dar errores que se expliquen para depurar, evitar problemas al uso de la biblioteca y quizás poder asumir cuando se use alguna monada o función do.
    - [EspVect.VectorF](src/EspVect/VectorF.hs) contiene las funciones para poder trabajar con vectores como sumas, producto por escalar, entre otras.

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
- Los siguientes pasos para la versión 0.4.0.0 es manejar el tipo de dato Poligono como una lista de lados continuos.
- Evaluar la posibilidad de poder tener un módulo de trigonometría propio.
- Pasar el tipo de dato Punto2D a un tipo de dato general que tenga a Punto2D y a Punto3D como en el caso de Vector.
- Crear los errores posibles para las operaciones de Punto que puedan dar error.
- Crear un módulo para poder hacer conversiones que en teoría no tienen sentido como sumar un vector bidimensional y uno tridimensional, tomando a todo vector bidimensional como un vector dentro del subespacio vectorial tridimensional pero en el plano cuando $z = 0$.
- Hacer un módulo para pasar los Vectores a Puntos y viceversa.

## 🤖 Sobre el uso de la IA
Esta biblioteca está construida $100\%$ por humanos. Solo se han hecho preguntas a la IA Gemini en modo Auto, sobre como estructurar el proyecto, ayuda para la generación del archivo [.cabal](LabGAn.cabal) (en configuraciones puntuales) y para pedir recomendaciones sobre como debería de avanzar el proyecto.
Para limpiar los errores y pedir ayuda se utiliza el sitio de [haskell.org](https://www.haskell.org/), [hackage](https://hackage.haskell.org/), [hoogle](https://hoogle.haskell.org/) y de la [HaskellWiki](https://wiki.haskell.org/index.php?title=Haskell) para la documentación, explicación y consulta para desarrollar toda la biblioteca.

## 📜 Licencia
Este proyecto está bajo la licencia [MIT](https://mit-license.org/). Puede ser usada libremente, modificada y distribuible libremente siempre y cuando se mantenga la atribución correspondiente a la biblioteca.

## 🤝 Contribuciones
Las contribuciones son bienvenidas. Para grandes cambios, abre primero un issue para discutir lo que te gustaría mejorar.
