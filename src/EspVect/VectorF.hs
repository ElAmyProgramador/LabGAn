-- en este módulo se encuentran las funciones para trabajar con los vectores
module EspVect.VectorF where

import EspVect.Vector

sumaVectores :: Floating a => Vector a -> Vector a -> Vector a
sumaVectores (Vector2D x1 y1) (Vector2D x2 y2)          = 
    Vector2D (x1 + x2) (y1 + y2)
sumaVectores (Vector3D x1 y1 z1) (Vector3D x2 y2 z2)    =
    Vector3D (x1 + x2) (y1 + y2) (z1 + z2)

diferenciaVectores :: Floating a => Vector a -> Vector a -> Vector a
diferenciaVectores (Vector2D x1 y1) (Vector2D x2 y2)        =
    Vector2D (x1 + x2) (y1 + y2)
diferenciaVectores (Vector3D x1 y1 z1) (Vector3D x2 y2 z2)  =
    Vector3D (x1 + x2) (y1 + y2) (z1 + z2)

-- Definición del producto por escalar por definición común del álgebra lineal ·: F × V → V
productoEscalar :: Floating a => a -> Vector a -> Vector a
productoEscalar escalar (Vector2D x y)      = Vector2D (escalar * x) (escalar * y)
productoEscalar escalar (Vector3D x y z)    = Vector3D (escalar * x) (escalar * y) (escalar * z)

-- para distinguir de la función magnitud del módulo Geometria, norma se usará para la magnitud del vector
norma :: Floating a => Vector a -> a
norma (Vector2D x y)    = sqrt $ x^2 + y^2
norma (Vector3D x y z)  = sqrt $ x^2 + y^2 + z^2

-- el producto punto calculado por las componentes de cada vector ·: V × V → V
productoPunto :: Floating a => Vector a -> Vector a -> a
productoPunto (Vector2D x1 y1) (Vector2D x2 y2)         =
    Vector2D (x1 * x2) (y1 * y2)
productoPunto (Vector3D x1 y1 z1) (Vector3D x2 y2 z2)   =
    Vector3D (x1 * x2) (y1 * y2) (z1 * z2)
