-- Todo lo básico sobre el tipo de dato y algunas operaciones
module EspVect.Vector where

data Vector a = Vector2D a a -- un vector de la forma normal que va del origen hacia a
    | Vector3D a a a 

-- unas constantes en el vector
vectorNulo2D ::Num a => Vector a
vectorNulo2D = Vector2D 0 0

vectorNulo3D :: Num a => Vector a
vectorNulo3D = Vector3D 0 0 0

-- instancias personalizadas

-- instancia de Show
instance Show a => Show (Vector a) where
    show :: Vector a -> String
    show (Vector2D x y)     = "<" ++ (show x) ++ "," ++ (show y) ++ ">"
    show (Vector3D x y z)   = "<" ++ (show x) ++ "," ++ (show y) ++ "," ++ (show z) ++ ">"

-- instancia Eq
instance Eq a => Eq (Vector a) where
    (==) :: Vector a -> Vector a -> Bool
    (Vector2D x1 y1) == (Vector2D x2 y2)        = a && b
        where
            a = x1 == x2
            b = y1 == y2
    (Vector3D x1 y1 z1) == (Vector3D x2 y2 z2)  = a && b && c
        where
            a = x1 == x2
            b = y1 == y2
            c = z1 == z2
    (/=) :: Vector a -> Vector a -> Bool
    (Vector2D x1 y1) /= (Vector2D x2 y2)        = a || b
        where
            a = x1 /= x2
            b = y1 /= y2
    (Vector3D x1 y1 z1) /= (Vector3D x2 y2 z2)  = a || b || c
        where
            a = x1 /= x2
            b = y1 /= y2
            c = z1 /= z2
