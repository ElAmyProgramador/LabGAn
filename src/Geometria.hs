module Geometria (
    module Geometria.Tipos
) where

import Geometria.Tipos
import Geometria.Punto
import Geometria.Segmento
import Geometria.Poligono

-- Aquí hay algunas cosas para hacer tests desde GHCi
-- Se reocmienda escribir cada argumento del punto como un número con decimales para poder trabajar con las divisiones de Haskell

p1 = Punto2D 5.0 2.0
p2 = Punto2D 5.0 3.0
p3 = Punto2D 3.0 1.0
p4 = Punto2D 1.0 2.0
p5 = Punto2D (-1.0) 3.0
p6 = Punto2D 2.0 5.0
p7 = Punto2D 4.0 2.0

-- algunos objetos del módulo Poligono
t1 = Triangulo p1 p2 p3
c1 = Cuadrilatero (Punto2D 1.0 1.0) (Punto2D 7.0 3.0) (Punto2D 9.0 8.0) (Punto2D 3.0 8.0)

-- algunos segmentos de recta
-- estos si son continuos
seg1 = Segmento p1 p2
seg2 = Segmento p1 p3

-- estos no
seg3 = Segmento p4 p5
seg4 = Segmento p6 p7
