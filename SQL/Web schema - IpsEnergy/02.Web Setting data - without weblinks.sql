
-- IpsEnergy193


INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'a7c70737-5d7a-ed11-8191-00155d018800', N'HomePage', NULL, N'<style>
    div.bt_1 {
        background: url(/images/HomePage/01_dashboard_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_1:hover {
            background: url(/images/HomePage/01_dashboard_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_2 {
        background: url(/images/HomePage/02_assets_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_2:hover {
            background-image: url(/images/HomePage/02_assets_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_3 {
        background: url(/images/HomePage/03_3d_models_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_3:hover {
            background-image: url(/images/HomePage/03_3d_models_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_4 {
        background: url(/images/HomePage/04_analysys_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_4:hover {
            background-image: url(/images/HomePage/04_analysys_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_5 {
        background: url(/images/HomePage/05_reports_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_5:hover {
            background-image: url(/images/HomePage/05_reports_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_6 {
        background: url(/images/HomePage//06_financials_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_6:hover {
            background-image: url(/images/HomePage//06_financials_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_7 {
        background: url(/images/HomePage/07_windows_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_7:hover {
            background-image: url(/images/HomePage/07_windows_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_8 {
        background: url(/images/HomePage/08_geomap.png);
        height: 70px;
        width: 70px;
    }

        div.bt_8:hover {
            background-image: url(/images/HomePage/08_geomap_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_9 {
        background: url(/images/HomePage/09_asset_type.png);
        height: 70px;
        width: 70px;
    }

        div.bt_9:hover {
            background-image: url(/images/HomePage/09_asset_type_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_10 {
        background: url(/images/HomePage/medical/14_surveys_questionnaires.png);
        height: 70px;
        width: 70px;
    }

        div.bt_10:hover {
            background-image: url(/images/HomePage/medical/14_surveys_questionnaires.png);
            height: 70px;
            width: 70px;
        }

    div.bt_11 {
        background: url(/images/HomePage/belmedic/13_results.png);
        height: 70px;
        width: 70px;
    }

        div.bt_11:hover {
            background-image: url(/images/HomePage/belmedic/13_results.png);
            height: 70px;
            width: 70px;
        }

    div.bt_12 {
        background: url(/images/HomePage/system_health_monitor_dashboard.png);
        height: 70px;
        width: 70px;
    }

        div.bt_12:hover {
            background-image: url(/images/HomePage/system_health_monitor_dashboard_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_13 {
        background: url(/images/HomePage/linear_map.png);
        height: 70px;
        width: 70px;
    }

        div.bt_13:hover {
            background-image: url(/images/HomePage/linear_map.png);
            height: 70px;
            width: 70px;
        }

    .inner-background {
        padding: 65px 75px;
        background: rgba(255, 255, 255, 0.5);
        box-shadow: 0px 1px 50px #323e48;
        border-radius: 15px;
    }

    .no_txt_decoration {
        text-decoration: none;
    }

    .icon_box_width {
        /* width: 200px; */
        margin: 10px;
    }

    .default-flex {
        display: -webkit-box;
        display: -moz-box;
        display: -ms-flexbox;
        display: -webkit-flex;
        display: flex;
    }

    .box {
        align-items: center;
        justify-content: center;
        flex-direction: column;
    }

    .center {
        -webkit-box-orient: vertical;
        -moz-box-orient: vertical;
        box-orient: vertical;
        -webkit-box-pack: center;
        -moz-box-pack: center;
        box-pack: center;
        -webkit-box-direction: normal;
        -moz-box-direction: normal;
        box-direction: normal;
        -webkit-box-align: center;
        -moz-box-align: center;
        box-align: center;
    }
</style>
<div class="default-flex center"
     style="min-height: 60em; justify-content: center; align-items: center;
    font-family: ''Roboto Condensed'', sans-serif; font-size: 16px; font-weight: 600;
    background: url(@Model.HomePageBackGroundUrl);margin-left: -15px;margin-right: -15px;min-height: calc(100vh - 40px);">
    <div class="default-flex inner-background" style="padding: 50px; flex-direction: column; -webkit-box-orient: vertical; -webkit-box-direction: normal; -ms-flex-direction: column;">
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
    @if (!string.IsNullOrEmpty(Model.OMDAshboard))
{
    <a href="@Model.OMDAshboard" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center; align-content: center;">
        <div class="box">
            <div class="bt_1" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Dashboards</div>
        </div>
    </a>
}
@if (!string.IsNullOrEmpty(Model.NetworkModelBrowser))
{
    <a href="@Model.NetworkModelBrowser" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
        <div class="box">
            <div class="bt_2" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase; margin-top: 20px; text-align: center;">Assets</div>
        </div>
    </a>
}
<a href="http://3dscan.ips-energy.com/" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_3" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">3d models</div>
    </div>
</a>
</div>
<div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
    @if (!string.IsNullOrEmpty(Model.LUNA))
{
    <a href="@Model.LUNA" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
        <div class="box">
            <div class="bt_4" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">IPS-Luna</div>
        </div>
    </a>
}
@if (!string.IsNullOrEmpty(Model.Reports))
{
    <a href="@Model.Reports" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
        <div class="box">
            <div class="bt_5" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Reports</div>
        </div>
    </a>
}
<a href="/Publisher/GeolocationMap" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_8" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Geomap</div>
    </div>
</a>
</div>
<div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
    <a href="/Publisher/SystemHealthMonitor" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_12" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">System Health Monitor</div>
    </div>
</a>
<a href="/Publisher/SystemHealthWaterMonitor" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_12" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">System Health Water Monitor</div>
    </div>
</a>
<a href="https://www.insidemaps.com/app/walkthrough-v2/?projectId=4xxZFue5zQ&env=production" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_3" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">3d Walktrough Indoor</div>
    </div>
</a>
</div>
<div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
    <a href=" https://www.insidemaps.com/app/walkthrough-v2/?projectId=DMoORcw0S6&env=production" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
    <div class="box">
        <div class="bt_3" style="margin: 0 4em;"></div>
        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">3d Walktrough Outdoor</div>
    </div>
</a>
@if (!string.IsNullOrEmpty(Model.XnmProductionUrl))
{
    <a href="@Model.XnmProductionUrl/#/exertifies/manage" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
        <div class="box">
            <div class="bt_10" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Education & Certifications</div>
        </div>
    </a>
}
@if (!string.IsNullOrEmpty(Model.XnmProductionUrl))
{
    <a href="@Model.XnmProductionUrl/#/surveys/manage" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
        <div class="box">
            <div class="bt_11" style="margin: 0 4em;"></div>
            <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Surveys & Questionnaires</div>
        </div>
    </a>
}
</div>
    </div>
</div>')
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'19125be8-d77a-ed11-8191-00155d018800', N'HomePageTest', NULL, N'<link href="https://fonts.googleapis.com/css?family=Roboto+Condensed" rel="stylesheet">
<style>
    div.bt_1 {
        background: url(/images//HomePage/01_dashboard_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_1:hover {
            background: url(/images//HomePage/01_dashboard_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_2 {
        background: url(/images//HomePage/02_assets_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_2:hover {
            background-image: url(/images//HomePage/02_assets_icon_hover.gif);
            height: 70px;
            width: 70px;
        }


    div.bt_4 {
        background: url(/images//HomePage/04_analysys_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_4:hover {
            background-image: url(/images//HomePage/04_analysys_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_5 {
        background: url(/images//HomePage/05_reports_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_5:hover {
            background-image: url(/images//HomePage/05_reports_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

        /*.locklear-brand img {
            width: 30px;
            padding-top: 5px;
            padding-bottom: 0px;
            margin: 0px;
        }*/

        .locklear-brand ul {
            display: none;
            position: absolute;
            margin-left: 124px;
            margin-top: -120px;
        }

        .locklear-brand:hover > ul {
            display: block;
        }

        /*.locklear-brand:hover {
            border-left: 1px solid #000;
            border-top: 1px solid #000;
            border-bottom: 1px solid #000;
            box-shadow: -6px 1px 5px rgba(0,0,0,0.5);
        }*/

        .locklear-brand ul li {
            width: 120px;
            float: none;
            display: list-item;
            position: relative;
        }

    div.bt_7 {
        background: url(/images//HomePage/07_windows_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_7:hover {
            background-image: url(/images//HomePage/07_windows_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_8 {
        background: url(/images//HomePage/08_geomap.png);
        height: 70px;
        width: 70px;
    }

        div.bt_8:hover {
            background-image: url(/images//HomePage/08_geomap_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_9 {
        background: url(/images//HomePage/09_asset_type.png);
        height: 70px;
        width: 70px;
    }

        div.bt_9:hover {
            background-image: url(/images//HomePage/09_asset_type_hover.gif);
            height: 70px;
            width: 70px;
        }

    .inner-background {
        padding: 65px 75px;
        background: rgba(255, 255, 255, 0.5);
        box-shadow: 0px 1px 50px #323e48;
        border-radius: 15px;
    }

    .no_txt_decoration {
        text-decoration: none;
    }

    .icon_box_width {
        /* width: 200px; */
        margin: 10px;
    }

    .default-flex {
        display: -webkit-box;
        display: -moz-box;
        display: -ms-flexbox;
        display: -webkit-flex;
        display: flex;
    }

    .box {
        align-items: center;
        justify-content: center;
        flex-direction: column;
    }

    .center {
        -webkit-box-orient: vertical;
        -moz-box-orient: vertical;
        box-orient: vertical;
        -webkit-box-pack: center;
        -moz-box-pack: center;
        box-pack: center;
        -webkit-box-direction: normal;
        -moz-box-direction: normal;
        box-direction: normal;
        -webkit-box-align: center;
        -moz-box-align: center;
        box-align: center;
    }

</style>
<script>
    function GoTo(link) {
        event.preventDefault();
        window.location =  link
    }

</script>

<div class="default-flex center" style="min-height: 60em; justify-content: center; align-items: center; font-family: ''Roboto Condensed'', sans-serif; font-size: 16px; font-weight: 600;
background: url(/images//HomePage/bgr.jpg);margin-left: -15px;margin-right: -15px;min-height: calc(100vh - 40px);">
    <div class="default-flex inner-background" style="padding: 50px; flex-direction: column; -webkit-box-orient: vertical; -webkit-box-direction: normal; -ms-flex-direction: column;">
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="@Config.OMDAshboard" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center; align-content: center;">
                <div class="box">
                    <div class="bt_1" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Dashboards</div>
                </div>
            </a>
            <a href="@Config.NetworkModelBrowser" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_2" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase; margin-top: 20px; text-align: center;">Network Model</div>
                </div>
            </a>
            <a href="@Config.Reports" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box locklear-brand">
                    <div class="bt_5" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Reports</div>
                    <ul>
                        <li><div onClick="GoTo(''@Config.ADMS'')">ADMS</div></li>
                        <li><div onClick="GoTo(''@Config.MIDAS'')">MIDAS</div></li>
                        <li><div onClick="GoTo(''@Config.MISO'')">MISO</div></li>
                        <li><div onClick="GoTo(''@Config.KPI'')">KPI</div></li>
                    </ul>
                </div>

            </a>

        </div>
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="@Config.LUNA" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_4" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">IPS-Luna</div>
                </div>
            </a>
            @if (Config.RDP)
            {
                <a href="IpsEnergy.rdp" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                    <div class="box">
                        <div class="bt_7" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">
                            IPS Energy
                        </div>
                    </div>
                </a>
            }
            <a href="/Publisher/GeolocationMap" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_8" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Geomap</div>
                </div>
            </a>
        </div>
    </div>
</div>

')
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4a333645-ed7a-ed11-8191-00155d018800', N'DisableGoogleMaps', N'False', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'1d8cb337-ee7a-ed11-8191-00155d018800', N'ShowMdiAttributesLabels', N'false', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'cd3d8142-ee7a-ed11-8191-00155d018800', N'MdiAttributesLabelStepName', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'ce3d8142-ee7a-ed11-8191-00155d018800', N'MdiAttributesLabelRunningValue', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'e7e3d54e-ee7a-ed11-8191-00155d018800', N'MdiAttributesLabelResult', N'444', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'e8e3d54e-ee7a-ed11-8191-00155d018800', N'MdiAttributesLabelAlarm', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'dd59e1d5-5d7c-ed11-8191-00155d018800', N'HomePageTestAnother', NULL, N'<link href="https://fonts.googleapis.com/css?family=Roboto+Condensed" rel="stylesheet">
<style>
    div.bt_1 {
        background: url(/images/HomePage/01_dashboard_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_1:hover {
            background: url(/images/HomePage/01_dashboard_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_2 {
        background: url(/images/HomePage/02_assets_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_2:hover {
            background-image: url(/images/HomePage/02_assets_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_3 {
        background: url(/images/HomePage/03_3d_models_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_3:hover {
            background-image: url(/images/HomePage/03_3d_models_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_4 {
        background: url(/images/HomePage/04_analysys_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_4:hover {
            background-image: url(/images/HomePage/04_analysys_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_5 {
        background: url(/images/HomePage/05_reports_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_5:hover {
            background-image: url(/images/HomePage/05_reports_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_6 {
        background: url(/images/HomePage//06_financials_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_6:hover {
            background-image: url(/images/HomePage//06_financials_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_7 {
        background: url(/images/HomePage/07_windows_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_7:hover {
            background-image: url(/images/HomePage/07_windows_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_8 {
        background: url(/images/HomePage/08_geomap.png);
        height: 70px;
        width: 70px;
    }

        div.bt_8:hover {
            background-image: url(/images/HomePage/08_geomap_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_9 {
        background: url(/images/HomePage/09_asset_type.png);
        height: 70px;
        width: 70px;
    }

        div.bt_9:hover {
            background-image: url(/images/HomePage/09_asset_type_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_10 {
        background: url(/images/HomePage/medical/14_surveys_questionnaires.png);
        height: 70px;
        width: 70px;
    }

        div.bt_10:hover {
            background-image: url(/images/HomePage/medical/14_surveys_questionnaires.png);
            height: 70px;
            width: 70px;
        }

    div.bt_11 {
        background: url(/images/HomePage/belmedic/13_results.png);
        height: 70px;
        width: 70px;
    }

        div.bt_11:hover {
            background-image: url(/images/HomePage/belmedic/13_results.png);
            height: 70px;
            width: 70px;
        }

    .inner-background {
        padding: 65px 75px;
        background: rgba(255, 255, 255, 0.5);
        box-shadow: 0px 1px 50px #323e48;
        border-radius: 15px;
    }

    .no_txt_decoration {
        text-decoration: none;
    }

    .icon_box_width {
        /* width: 200px; */
        margin: 10px;
    }

    .default-flex {
        display: -webkit-box;
        display: -moz-box;
        display: -ms-flexbox;
        display: -webkit-flex;
        display: flex;
    }

    .box {
        align-items: center;
        justify-content: center;
        flex-direction: column;
    }

    .center {
        -webkit-box-orient: vertical;
        -moz-box-orient: vertical;
        box-orient: vertical;
        -webkit-box-pack: center;
        -moz-box-pack: center;
        box-pack: center;
        -webkit-box-direction: normal;
        -moz-box-direction: normal;
        box-direction: normal;
        -webkit-box-align: center;
        -moz-box-align: center;
        box-align: center;
    }
</style>

<div class="default-flex center" style="min-height: 60em; justify-content: center; align-items: center; font-family: ''Roboto Condensed'', sans-serif; font-size: 16px; font-weight: 600;
background: url(/images/HomePage/bgr.jpg);margin-left: -15px;margin-right: -15px;min-height: calc(100vh - 40px);">
    <div class="default-flex inner-background" style="padding: 50px; flex-direction: column; -webkit-box-orient: vertical; -webkit-box-direction: normal; -ms-flex-direction: column;">
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="@Config.OMDAshboard" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center; align-content: center;">
                <div class="box">
                    <div class="bt_1" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Dashboards</div>
                </div>
            </a>
            <a href="@Config.NetworkModelBrowser" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_2" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase; margin-top: 20px; text-align: center;">Assets</div>
                </div>
            </a>
            <a href="http://3dscan.ips-energy.com/" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_3" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">@T("3d models")</div>
                </div>
            </a>
        </div>

        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="@Config.LUNA" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_4" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">IPS-Luna</div>
                </div>
            </a>
            <a href="@Config.Reports" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_5" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Reports</div>
                </div>
            </a>
            @if (Config.RDP)
            {
                <a href="IpsEnergy.rdp" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                    <div class="box">
                        <div class="bt_7" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">
                            IPS Energy
                        </div>
                    </div>
                </a>
            }

        </div>

        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="https://www.insidemaps.com/app/walkthrough-v2/?projectId=4xxZFue5zQ&env=production" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_3" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">@T("3d Walktrough Indoor")</div>
                </div>
            </a>
            <a href="/Publisher/GeolocationMap" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_8" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Geomap</div>
                </div>
            </a>
            <a href=" https://www.insidemaps.com/app/walkthrough-v2/?projectId=DMoORcw0S6&env=production" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_3" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">@T("3d Walktrough Outdoor")</div>
                </div>
            </a>
        </div>
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="@Config.XnmProductionUrl/#/exertifies/manage" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_10" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Education & Certifications</div>
                </div>
            </a>
            <a href="@Config.XnmProductionUrl/#/surveys/manage" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_11" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Surveys & Questionnaires</div>
                </div>
            </a>
        </div>
    </div>
</div>
')
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'27540be0-41d9-ed11-8198-00155d018800', N'RemoveUnwantedLocalization', N'v3', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'5bbe21b6-1ee0-ed11-8198-00155d018800', N'SystemHealthMonitorPieAssetGroups', N'Bushing, Overhead Line, Power Cable, Pole (Pylon)', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4df5d94c-5e2d-ee11-81a7-00155d018800', N'HideGeneralTabOnAssetAnalysis', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'7752fd56-a124-ef11-81bd-00155d018800', N'RDP', N'false', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'81838dd6-a124-ef11-81bd-00155d018800', N'XnmProductionUrl', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'fc1f238d-a424-ef11-81bd-00155d018800', N'LUNA', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'92b2d0a3-a424-ef11-81bd-00155d018800', N'OMDAshboard', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'0cd2e334-a524-ef11-81bd-00155d018800', N'KPI', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'0dfe5c5b-a524-ef11-81bd-00155d018800', N'ADMS', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'0efe5c5b-a524-ef11-81bd-00155d018800', N'MIDAS', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'7b436775-a524-ef11-81bd-00155d018800', N'MISO', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'bb174e94-a524-ef11-81bd-00155d018800', N'AIP', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'd149d987-a624-ef11-81bd-00155d018800', N'LinearMapUrl', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'136f825c-47ff-ef11-81d2-00155d018800', N'GoogleMapPortletWater', N'69c19b42-8065-472a-8d97-b4e3ebdcee1c', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'3ab41b00-1f16-f011-81d4-00155d018800', N'ShowWidgetWhenThereIsNoDataInDatasource', N'true', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'a5dcbbd5-4bc5-41e3-8701-019ae8190cc1', N'ShortCachingDurationInSeconds', N'10', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'a4a7e943-0502-4ed5-b97b-05485834aa1c', N'Reports', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'3522f2b1-a293-4843-9795-0e8e7765a31a', N'SystemHealthMonitorExcludePieAssetGroups', N'Circuit Breaker', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'edbccece-8c11-43d9-950a-148874bc133c', N'IpsSmartGridWebService', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'eea366d6-70ea-491b-a457-1988e595e50d', N'ODataService', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4e0fac71-c4a9-4e7d-a5f0-1d475743c5f0', N'ShowCriticalityTOD', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'e4d3e0a4-3fd6-4f63-9fa3-2299eff65a71', N'asideBackgroundColorLight', N'#45454599', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'9ed62426-350a-424f-9194-2ac02499d9c1', N'GPS_Latitude', N'48.043316157282035', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'c18c77fa-7ece-458f-9237-33729b1d8fe4', N'SystemHealthMonitorDashboard', N'aa282a1d-1410-43d3-b4c7-8feb81d110cc', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'249678bd-fc9b-4ab6-aaaf-4eb572aef710', N'ShowLoadMaintenanceActivity', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'7c018049-efb0-4a72-a1bf-50a196c104dc', N'SetMarginsOnMdiPortletToZero', N'false', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'518bc8c2-0405-4e36-b73d-6c68d1e3983e', N'SystemHealthMonitorDashboardWater', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'6303206f-ebc8-46b8-9c9d-6e408de15ae2', N'HomePageBackGroundUrl', N'/images/HomePage/bgr.jpg', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'306304c8-1da8-4040-9a18-6f6249f25737', N'IsAuthenticatedInterval', N'60000', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4155b307-17c6-4493-b288-73a63a8c7c9c', N'EncodeHtmlHelper', N'false', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'aeb127e3-4260-4fb5-947a-7462244252ef', N'HomePage(de-DE)', NULL, N'<link href="https://fonts.googleapis.com/css?family=Roboto+Condensed" rel="stylesheet">
<style>
    div.bt_1 {
        background: url(/images/HomePage/01_dashboard_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_1:hover {
            background: url(/images/HomePage/01_dashboard_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_2 {
        background: url(/images/HomePage/02_assets_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_2:hover {
            background-image: url(/images/HomePage/02_assets_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_3 {
        background: url(/images/HomePage/03_3d_models_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_3:hover {
            background-image: url(/images/HomePage/03_3d_models_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_4 {
        background: url(/images/HomePage/04_analysys_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_4:hover {
            background-image: url(/images/HomePage/04_analysys_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_5 {
        background: url(/images/HomePage/05_reports_icon.png);
        height: 70px;
        width: 70px;
    }

        div.bt_5:hover {
            background-image: url(/images/HomePage/05_reports_icon_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_6 {
        background: url(/images/HomePage//06_financials_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_6:hover {
            background-image: url(/images/HomePage//06_financials_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_7 {
        background: url(/images/HomePage/07_windows_icons.png);
        height: 70px;
        width: 70px;
    }

        div.bt_7:hover {
            background-image: url(/images/HomePage/07_windows_icons_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_8 {
        background: url(/images/HomePage/08_geomap.png);
        height: 70px;
        width: 70px;
    }

        div.bt_8:hover {
            background-image: url(/images/HomePage/08_geomap_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_9 {
        background: url(/images/HomePage/09_asset_type.png);
        height: 70px;
        width: 70px;
    }

        div.bt_9:hover {
            background-image: url(/images/HomePage/09_asset_type_hover.gif);
            height: 70px;
            width: 70px;
        }

    div.bt_10 {
        background: url(/images/HomePage/medical/14_surveys_questionnaires.png);
        height: 70px;
        width: 70px;
    }

        div.bt_10:hover {
            background-image: url(/images/HomePage/medical/14_surveys_questionnaires.png);
            height: 70px;
            width: 70px;
        }

    div.bt_11 {
        background: url(/images/HomePage/belmedic/13_results.png);
        height: 70px;
        width: 70px;
    }

        div.bt_11:hover {
            background-image: url(/images/HomePage/belmedic/13_results.png);
            height: 70px;
            width: 70px;
        }

    .inner-background {
        padding: 65px 75px;
        background: rgba(255, 255, 255, 0.5);
        box-shadow: 0px 1px 50px #323e48;
        border-radius: 15px;
    }

    .no_txt_decoration {
        text-decoration: none;
    }

    .icon_box_width {
        /* width: 200px; */
        margin: 10px;
    }

    .default-flex {
        display: -webkit-box;
        display: -moz-box;
        display: -ms-flexbox;
        display: -webkit-flex;
        display: flex;
    }

    .box {
        align-items: center;
        justify-content: center;
        flex-direction: column;
    }

    .center {
        -webkit-box-orient: vertical;
        -moz-box-orient: vertical;
        box-orient: vertical;
        -webkit-box-pack: center;
        -moz-box-pack: center;
        box-pack: center;
        -webkit-box-direction: normal;
        -moz-box-direction: normal;
        box-direction: normal;
        -webkit-box-align: center;
        -moz-box-align: center;
        box-align: center;
    }
</style>

<div class="default-flex center" style="min-height: 60em; justify-content: center; align-items: center; font-family: ''Roboto Condensed'', sans-serif; font-size: 16px; font-weight: 600;
background: url(/images/HomePage/bgr.jpg);margin-left: -15px;margin-right: -15px;min-height: calc(100vh - 40px);">
    <div class="default-flex inner-background" style="padding: 50px; flex-direction: column; -webkit-box-orient: vertical; -webkit-box-direction: normal; -ms-flex-direction: column;">
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            @if (!string.IsNullOrEmpty(Config.OMDAshboard))
            {
                <a href="@Config.OMDAshboard" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center; align-content: center;">
                    <div class="box">
                        <div class="bt_1" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Dashboards de</div>
                    </div>
                </a>
            }
            @if (!string.IsNullOrEmpty(Config.NetworkModelBrowser))
            {
                <a href="@Config.NetworkModelBrowser" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                    <div class="box">
                        <div class="bt_2" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase; margin-top: 20px; text-align: center;">Assets</div>
                    </div>
                </a>
            }
        </div>
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            @if (!string.IsNullOrEmpty(Config.LUNA))
            {
                <a href="@Config.LUNA" target="_blank" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                    <div class="box">
                        <div class="bt_4" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">IPS-Luna</div>
                    </div>
                </a>
            }
            @if (!string.IsNullOrEmpty(Config.Reports))
            {
                <a href="@Config.Reports" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                    <div class="box">
                        <div class="bt_5" style="margin: 0 4em;"></div>
                        <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Reports</div>
                    </div>
                </a>
            }
        </div>
        <div class="default-flex" style="flex-direction: row; justify-content: center; align-content: center;">
            <a href="/Publisher/GeolocationMap" class="default-flex no_txt_decoration icon_box_width" style="justify-content: center;">
                <div class="box">
                    <div class="bt_8" style="margin: 0 4em;"></div>
                    <div style="color: #383840; text-transform: uppercase;  margin-top: 20px; text-align: center;">Geomap</div>
                </div>
            </a>
        </div>
    </div>
</div>
')
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'ac49688a-d2bf-45ef-bc05-749af62c985b', N'IpsCoBrandingLogo', N'/images/ips_logo.svg', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'bd5496e5-583d-4b66-a31c-77f7eb995f58', N'AverageHealthScorePortletWater', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'8d5934d4-f9cb-486f-8df2-78af3d9d9b9c', N'NetworkModelBrowser', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'1ac03e4f-1db6-451c-91ca-7bc0fca7abce', N'asideBackgroundColorHover', N'#454545cc', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'c854bacc-9169-4fe6-8a9b-869ec31070c7', N'RedirectUrlEmbeddedMode', N'/Publisher/DashboardGroup/DashboardViewMenu', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'9747890b-3c32-41e4-a722-9337ea519a59', N'asideBackgroundColor', N'#3a3633', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'1352f0b6-8f1f-4738-9564-96020f62a235', N'SystemHealthMonitorCriticalAssetsPortletWater', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'e19a1183-8228-4680-8885-9954be692a5e', N'AverageHealthScorePortlet', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4dbc8864-39c6-446e-bbe8-9b0a5176b132', N'InstitutionID', N'51C4AFFF-A439-E911-90FD-901B0EA4AA72', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'80d30fcb-7374-4d28-b2c0-ac9ab533020b', N'XnmServer', N'', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'4927bee8-f6a9-4818-83dc-ade6fbc79023', N'SystemHealthMonitorCriticalAssetsPortlet', N'9c721743-9c00-4bcf-8ae5-29e5eada9a73', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'338207f9-0d8e-4afc-9a7a-b411a64c29af', N'SystemHealthMonitorPieAssetGroupsWater', N'Bushing, Overhead Line, Power Cable, Pole (Pylon)', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'780a3163-3949-4f45-bc19-c3ac44c9d85b', N'RedirectUrl', N'/HomePage/Default/Index', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'b89822a3-1a87-4c87-9133-cd921013b138', N'AutoRefresh', N'true', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'3a9b71b3-8356-4f83-ba73-cdc83ad8759f', N'ChildDatasourceCachingDurationInSeconds', N'5', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'5a25b8a5-6d1a-4ef3-9afc-d67aa6bdbfb7', N'ShowSubstationGpsCoordinates', N'true', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'12856a83-74c2-41fc-b7ac-d95b583023b6', N'FastReportsUrl', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'bf3d5197-6322-44be-9fe8-e2669dc23d70', N'InternalUsage', N'true', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'632a9a4c-6eb0-4ae3-91c6-eaaf417727ae', N'HidelabelImportanceOrange', NULL, NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'32c3ddbb-bef6-4ec7-b0f2-f3abb6257db4', N'MiniProfiler', N'false', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'b4d21249-f325-4521-9320-faed4ca4ed9a', N'GPS_Longitude', N'11.506075859069824', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'6546332b-a05e-49dc-86b4-fb5318725570', N'asideBackgroundColorEnd', N'#2a2725', NULL)
GO
INSERT [web].[Setting] ([SettingID], [Name], [Value], [Html]) VALUES (N'ab75c7f9-3eaa-42c0-9ec3-fc918f4233f0', N'SecretKey', N'90f3349e-d64f-4644-9c81-3265e8263748', NULL)
GO
