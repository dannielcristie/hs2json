-- app/Main.hs
module Main (main) where

import SimpleJSON
import qualified PutJSON
import qualified PrettyJSON
import Prettify (compact, pretty)

-- Dados de exemplo
exampleData :: JValue
exampleData = JObject 
    [ ("nome", JString "João Silva")
    , ("idade", JNumber 30)
    , ("ativo", JBool True)
    , ("endereço", JObject
        [ ("rua", JString "Av. Principal")
        , ("número", JNumber 123)
        , ("cidade", JString "Fortaleza")
        ])
    , ("hobbies", JArray 
        [ JString "programação"
        , JString "leitura"
        , JString "música"
        ])
    ]

main :: IO ()
main = do
    putStrLn "=== Renderização Simples ==="
    PutJSON.putJValue exampleData
    
    putStrLn "\n=== Renderização Compacta ==="
    putStrLn $ compact $ PrettyJSON.renderJValue exampleData
    
    putStrLn "\n=== Renderização Pretty (largura 40) ==="
    putStrLn $ pretty 40 $ PrettyJSON.renderJValue exampleData
    
    putStrLn "\n=== Renderização Pretty (largura 80) ==="
    putStrLn $ pretty 80 $ PrettyJSON.renderJValue exampleData
