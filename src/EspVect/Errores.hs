module EspVect.Errores where

data ErrorVector = DistintaDimension
    | VectorNulo

instance Show ErrorVector where
    show :: ErrorVector -> String
    show DistintaDimension  = "Los vectores son de distintas dimensiones"
    show VectorNulo         = "Esta operación no tiene sentido sobre el vector nulo"
