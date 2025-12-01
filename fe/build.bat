@echo off

if ""%2"" == """" goto doBuild
cd %1
sencha package build %2
exit
:doBuild
sencha package build %1