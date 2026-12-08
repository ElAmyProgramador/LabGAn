-- en este módulo se encuentran las funciones para trabajar con los vectores
module EspVect.VectorF where

import EspVect.Vector -- nuestro dato
import EspVect.Errores -- el tipo de dato con los errores que se vayan haciendo

sumaVectores :: Floating a => Vector a -> Vector a -> Either ErrorVector (Vector a)
sumaVectores (Vector2D _ _) (Vector3D _ _ _)            =
    Left $ DistintaDimension
sumaVectores (Vector3D _ _ _) (Vector2D _ _)            =
    Left $ DistintaDimension
sumaVectores (Vector2D x1 y1) (Vector2D x2 y2)          = 
    Right $ Vector2D (x1 + x2) (y1 + y2)
sumaVectores (Vector3D x1 y1 z1) (Vector3D x2 y2 z2)    =
    Right $ Vector3D (x1 + x2) (y1 + y2) (z1 + z2)

-- Definición del producto por escalar por definición común del álgebra lineal ·: F × V → V
productoEscalar :: Floating a => a -> Vector a -> Vector a
productoEscalar escalar (Vector2D x y)      = Vector2D (escalar * x) (escalar * y)
productoEscalar escalar (Vector3D x y z)    = Vector3D (escalar * x) (escalar * y) (escalar * z)

-- función para obtener el inverso aditivo de un vector
inversoVector :: Floating a => Vector a -> Vector a
inversoVector u = productoEscalar (-1) u

-- sustracción de vectores como u + (-v) usando el inverso de v en la suma
restaVectores :: Floating a => Vector a -> Vector a -> Either ErrorVector (Vector a)
restaVectores u v   = sumaVectores u (inversoVector v)

-- para distinguir de la función magnitud del módulo Geometria, norma se usará para la magnitud del vector
norma :: Floating a => Vector a -> a
norma (Vector2D x y)    = sqrt $ x^2 + y^2
norma (Vector3D x y z)  = sqrt $ x^2 + y^2 + z^2

-- el producto punto calculado por las componentes de cada vector ·: V × V → V
productoPunto :: Floating a => Vector a -> Vector a -> Either ErrorVector a
productoPunto (Vector2D _ _) (Vector3D _ _ _)           =
    Left $ DistintaDimension
productoPunto (Vector3D _ _ _) (Vector2D _ _)           =
    Left $ DistintaDimension
productoPunto (Vector2D x1 y1) (Vector2D x2 y2)         =
    Right $ (x1 * x2) + (y1 * y2)
productoPunto (Vector3D x1 y1 z1) (Vector3D x2 y2 z2)   =
    Right $ (x1 * x2) + (y1 * y2) + (z1 * z2)

-- función que solo toma los componentes de los vectores y los pasa a lista, para aplicar funciones génericas o inspeccionar cada componente
vectorALista :: Floating a => Vector a -> [a]
vectorALista (Vector2D x y)     = [x, y]
vectorALista (Vector3D x y z)   = [x, y, z]
