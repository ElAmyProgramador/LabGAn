module EspVect.Errores where

data ErrorVector = DistintaDimension

instance Show ErrorVector where
    show :: ErrorVector -> String
    show DistintaDimension  = "Los vectores son de distintas dimensiones"
