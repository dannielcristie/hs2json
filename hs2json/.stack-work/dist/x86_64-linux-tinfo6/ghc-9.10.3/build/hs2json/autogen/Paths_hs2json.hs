{-# LANGUAGE CPP #-}
{-# LANGUAGE NoRebindableSyntax #-}
#if __GLASGOW_HASKELL__ >= 810
{-# OPTIONS_GHC -Wno-prepositive-qualified-module #-}
#endif
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module Paths_hs2json (
    version,
    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,
    getDataFileName, getSysconfDir
  ) where


import qualified Control.Exception as Exception
import qualified Data.List as List
import Data.Version (Version(..))
import System.Environment (getEnv)
import Prelude


#if defined(VERSION_base)

#if MIN_VERSION_base(4,0,0)
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#else
catchIO :: IO a -> (Exception.Exception -> IO a) -> IO a
#endif

#else
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#endif
catchIO = Exception.catch

version :: Version
version = Version [0,1,0,0] []

getDataFileName :: FilePath -> IO FilePath
getDataFileName name = do
  dir <- getDataDir
  return (dir `joinFileName` name)

getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath




bindir, libdir, dynlibdir, datadir, libexecdir, sysconfdir :: FilePath
bindir     = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/bin"
libdir     = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/lib/x86_64-linux-ghc-9.10.3-56e0/hs2json-0.1.0.0-JtqF7mNPCbi6a6b2k1aXwp-hs2json"
dynlibdir  = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/lib/x86_64-linux-ghc-9.10.3-56e0"
datadir    = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/share/x86_64-linux-ghc-9.10.3-56e0/hs2json-0.1.0.0"
libexecdir = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/libexec/x86_64-linux-ghc-9.10.3-56e0/hs2json-0.1.0.0"
sysconfdir = "/home/cristie/Desktop/UFMA/2025.2/programacao_funcional/hs2json/hs2json/.stack-work/install/x86_64-linux-tinfo6/cb5fac670722c46cbcb370b60927d25aa20e779f863b7e65ae71f3c61e947223/9.10.3/etc"

getBinDir     = catchIO (getEnv "hs2json_bindir")     (\_ -> return bindir)
getLibDir     = catchIO (getEnv "hs2json_libdir")     (\_ -> return libdir)
getDynLibDir  = catchIO (getEnv "hs2json_dynlibdir")  (\_ -> return dynlibdir)
getDataDir    = catchIO (getEnv "hs2json_datadir")    (\_ -> return datadir)
getLibexecDir = catchIO (getEnv "hs2json_libexecdir") (\_ -> return libexecdir)
getSysconfDir = catchIO (getEnv "hs2json_sysconfdir") (\_ -> return sysconfdir)



joinFileName :: String -> String -> FilePath
joinFileName ""  fname = fname
joinFileName "." fname = fname
joinFileName dir ""    = dir
joinFileName dir fname
  | isPathSeparator (List.last dir) = dir ++ fname
  | otherwise                       = dir ++ pathSeparator : fname

pathSeparator :: Char
pathSeparator = '/'

isPathSeparator :: Char -> Bool
isPathSeparator c = c == '/'
