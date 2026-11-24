-- Este modulo tiene los tipos de datos así como su instanciación en clases.
-- La instanciación es manual en principio para que practique como hacerlo manualmente y tambien para que en caso de errores se puede ver como está definido algo y tener la estructura siempre a la vista

module Geometria.Tipos where

-- el tipo de dato Punto2D (Para R²)
data Punto2D a = Punto2D {
    coordX :: a,
    coordY :: a
}
-- coordX y coordY son funciones que directamente devuelven el valor en la coordenada x e y

-- cuadrante en el plano cartesiano
data Cuadrante = I | II | III | IV

-- tipo de dato Segmento, para mayor expresividad
data Segmento a = Segmento {
    extremoA :: Punto2D a,
    extremoB :: Punto2D a
}

-- Instanciación de clases

-- Punto2D
-- Show
instance Show a => Show (Punto2D a) where
    show :: Punto2D a -> String
    show (Punto2D x y) = "(" ++ show x ++ "," ++ show y ++ ")"

-- Eq
instance Eq a => Eq (Punto2D a) where
    (==) :: Punto2D a -> Punto2D a -> Bool
    (Punto2D x1 y1) == (Punto2D x2 y2) =
        x1 == x2 && y1 == y2
    (/=) :: Punto2D a -> Punto2D a -> Bool
    (Punto2D x1 y1) /= (Punto2D x2 y2) =
        x1 /= x2 || y1 /= y2

-- Cuadrante
instance Show Cuadrante where
    show I      = "I"
    show II     = "II"
    show III    = "III"
    show IV     = "IV"

-- Segmento
-- Show
instance Show a => Show (Segmento a) where
    show :: Segmento a -> String
    show (Segmento a b) = "Segmento " ++ show a ++ "--" ++ show b

-- Eq
instance Eq a => Eq (Segmento a) where
    (==) :: Segmento a -> Segmento a -> Bool
    (Segmento a b) == (Segmento c d) =
        (a == c || a == d) && (b == d || b == c) -- el || es para que compare uno por uno todos los puntos, de lo contrario solo sería cierto si es el mismo segmento dirigido
    (/=) :: Segmento a -> Segmento a -> Bool
    (Segmento a b) /= (Segmento c d) =
        a /= c || a /= d || b /= c || b /= d -- si al menos uno de los puntos del segmento es distinto uno del otro, entonces el segmento es distinto

