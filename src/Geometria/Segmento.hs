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

-- Aquí algunas funciones para ver si 2 segmentos se intersecan en sus extremos
segmentosContinuos :: Eq a => Segmento a -> Segmento a -> Bool
segmentosContinuos segmento1 segmento2 =
    let comp1 = extremoA segmento1 == extremoA segmento2
        comp2 = extremoA segmento1 == extremoB segmento2
        comp3 = extremoB segmento1 == extremoA segmento2
        comp4 = extremoB segmento1 == extremoB segmento2
        bool1 = comp1 || comp2
        bool2 = comp3 || comp4
    in (segmento1 /= segmento2) && (bool1 || bool2)
    -- elimina el caso donde se compara el mismo segmento, entonces se pide que además sean distintos
    -- bool1 || bool2 es basicamente comp1 || comp2 || comp3 || comp4, no lo escribi asi para mas legibilidad

puntoUnionSegmentos :: Eq a => Segmento a -> Segmento a -> Maybe (Punto2D a)
puntoUnionSegmentos segmento1 segmento2 =
    if segmentosContinuos segmento1 segmento2 then
        auxiliar1 segmento1 segmento2
    else Nothing
    where
        auxiliar1 :: Eq a => Segmento a -> Segmento a -> Maybe (Punto2D a)
        auxiliar1 segmentoA segmentoB
            | extremoA segmentoA == extremoA segmentoB  = Just $ extremoA segmentoA
            | extremoA segmentoA == extremoB segmentoB  = Just $ extremoA segmentoA
            | extremoB segmentoA == extremoA segmentoB  = Just $ extremoB segmentoA
            | extremoB segmentoA == extremoB segmentoB  = Just $ extremoB segmentoA
            | otherwise                                 = Nothing
