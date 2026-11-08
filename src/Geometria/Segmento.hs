-- Solo algo simple como dividir un segmento de Recta en una razón dada
module Geometria.Segmento where

import Geometria.Tipos
import Geometria.Punto

-- la función para determinar la longitud de un segmento dado, rehusando la función distanciaPuntos2D de Geometria.Punto
longitud :: (Floating a, Fractional a) => Segmento a -> a
longitud ab = distanciaPuntos2D (extremoA ab) (extremoB ab)

-- la función ahora tomará un Segmento (tipo de dato en Geometria.Tipos)
seccionPunto :: (Fractional a, Eq a) => Segmento a -> a -> Maybe (Punto2D a)
seccionPunto _ (-1) = Nothing
seccionPunto (Segmento a b) r = Just $ Punto2D x y
    where
        x = (coordX a + (r * coordX b)) / (1 + r)
        y = (coordY a + (r * coordY b)) / (1 + r)

pMSegmento :: (Fractional a, Eq a) => Segmento a -> Maybe (Punto2D a)
pMSegmento s = seccionPunto s 1 -- cuando la razón es uno, entonces hay un punto que parte al segmento en 2 partes iguales, y ese punto es el punto medio

pendiente :: Fractional a => Segmento a -> a
pendiente (Segmento a b) = y / x
    where
        y = coordY b - coordY a
        x = coordX b - coordX a

-- aquí empieza sobre la suma de segmentos
-- tomando un segmento (a, b) -- (c, d) y otro (e, f) -- (g, h), verificamos si son continuos si y solo sí un punto del primero está en el segundo
-- este será un valor booleano y será una función auxiliar

segmentosContinuos :: Eq a => Segmento a -> Segmento a -> Bool
segmentosContinuos segmentoA segmentoB =
    -- para eliminar la ambiguedad si se compara el mismo segmento, entonces pedimos que los segmentos sean distintos
    let comp1 = extremoA segmentoA == extremoA segmentoB
        comp2 = extremoA segmentoA == extremoB segmentoB
        comp3 = extremoB segmentoA == extremoA segmentoB
        comp4 = extremoB segmentoA == extremoB segmentoB
        bool1 = comp1 || comp2
        bool2 = comp3 || comp4
    in (segmentoA /= segmentoB) && (bool1 || bool2)

-- un segmento continuo va a ser una lista de los puntos que unen a los segmentos
segmentoContinuo :: Eq a => Segmento a -> Segmento a -> [Punto2D a]
segmentoContinuo segA segB =
    if segA /= segB && segmentosContinuos segA segB then
        [extremoA segA, extremoB segA, extremoA segB, extremoB segB]
    else []

-- ahora un intento de hacerlo con un tipo de dato que solo puede obtenerse mediante una condición
-- 1ro el tipo de dato SegmentoContinuo será una lista de puntos
-- 2do se creará un objeto SegmentoContinuo [segmento1, segmento2, ...] si al menos 2 segmentos son continuos
-- 3ro solo se podrá construir un SegmentoContinuo si se verifica que ambos son continuos y distintos

