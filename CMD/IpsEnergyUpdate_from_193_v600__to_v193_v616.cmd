SET ipsdatabase=databasename
SET sqlinstance=databaseservername
SET outputfile=.\Output.txt

echo ******* %date% %time% 08 .\IpsEnergy_v1.93_Upgrade_v600.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v600.sql" >>%outputfile%

echo ******* %date% %time% 09 .\IpsEnergy_v1.93_Upgrade_v601.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v601.sql" >>%outputfile%

echo ******* %date% %time% 10 .\IpsEnergy_v1.93_Upgrade_v602.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v602.sql" >>%outputfile%

echo ******* %date% %time% 11 .\IpsEnergy_v1.93_Upgrade_v602_Master_Data.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v602_Master_Data.sql" >>%outputfile%

echo ******* %date% %time% 12 .\IpsEnergy_v1.93_Upgrade_v603.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v603.sql" >>%outputfile%

echo ******* %date% %time% 13 .\IpsEnergy_v1.93_Upgrade_v604.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v604.sql" >>%outputfile%

echo ******* %date% %time% 14 .\IpsEnergy_v1.93_Upgrade_v605.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v605.sql" >>%outputfile%

echo ******* %date% %time% 15 .\IpsEnergy_v1.93_Upgrade_v606.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v606.sql" >>%outputfile%

echo ******* %date% %time% 16 .\IpsEnergy_v1.93_Upgrade_v607.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v607.sql" >>%outputfile%

echo ******* %date% %time% 17 .\IpsEnergy_v1.93_Upgrade_v607_Master_Data.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v607_Master_Data.sql" >>%outputfile%

echo ******* %date% %time% 18 .\IpsEnergy_v1.93_Upgrade_v608.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v608.sql" >>%outputfile%

echo ******* %date% %time% 19 .\IpsEnergy_v1.93_Upgrade_v609.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v609.sql" >>%outputfile%

echo ******* %date% %time% 20 .\IpsEnergy_v1.93_Upgrade_v610.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v610.sql" >>%outputfile%

echo ******* %date% %time% 21 .\IpsEnergy_v1.93_Upgrade_v610_Master_Data.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v610_Master_Data.sql" >>%outputfile%

echo ******* %date% %time% 22 .\IpsEnergy_v1.93_Upgrade_v611.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v611.sql" >>%outputfile%

echo ******* %date% %time% 23 .\IpsEnergy_v1.93_Upgrade_v612.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v612.sql" >>%outputfile%

echo ******* %date% %time% 24 .\IpsEnergy_v1.93_Upgrade_v613.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v613.sql" >>%outputfile%

echo ******* %date% %time% 25 .\IpsEnergy_v1.93_Upgrade_v614.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v614.sql" >>%outputfile%

echo ******* %date% %time% 26 .\IpsEnergy_v1.93_Upgrade_v615.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v615.sql" >>%outputfile%

echo ******* %date% %time% 27 .\IpsEnergy_v1.93_Upgrade_v615_Master_Data.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v615_Master_Data.sql" >>%outputfile%

echo ******* %date% %time% 28 .\IpsEnergy_v1.93_Upgrade_v616.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v616.sql" >>%outputfile%

echo ******* %date% %time% 29 .\IpsEnergy_v1.93_Upgrade_v616_Master_Data.sql >>%outputfile%
sqlcmd -S %sqlinstance% -d %ipsdatabase% -i ".\IpsEnergy_v1.93_Upgrade_v616_Master_Data.sql" >>%outputfile%

echo ******* %date% %time% update finished  >>%outputfile%
pause