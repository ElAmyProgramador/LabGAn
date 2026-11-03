-- Solo algo simple como dividir un segmento de Recta en una razón dada
module Geometria.Segmento where

import Geometria.Tipos
import Geometria.Punto

{-
-- la función tomará los 2 puntos (extremos de un segmento de recta) y la razón en la que se va a dividir
seccionPunto :: (Fractional a, Eq a) => Punto2D a -> Punto2D a -> a -> Maybe (Punto2D a)
seccionPunto _ _ (-1)   = Nothing
seccionPunto a b r      = Just $ Punto2D x y
    where
        x = (coordX a + (r * coordX b)) / (1 + r)
        y = (coordY a + (r * coordY b)) / (1 + r)

pendiente :: Fractional a => Punto2D a -> Punto2D a -> a
pendiente p1 p2 = a / b
    where
        a = coordY p2 - coordY p1
        b = coordX p2 - coordX p1
-}

-- la función para determinar la longitud de un segmento dado, rehusando la función distanciaPuntos2D de Geometria.Punto
longitud :: (Floating a, Fractional a) => Segmento a -> a
longitud (Segmento a b) = distanciaPuntos2D a b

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
