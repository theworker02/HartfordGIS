param(
  [string]$OutputDirectory = "outputs/hartford-road-infrastructure"
)

$ErrorActionPreference = 'Stop'

function Get-BearingDegrees {
  param([double]$Longitude1,[double]$Latitude1,[double]$Longitude2,[double]$Latitude2)
  $toRadians = [Math]::PI / 180
  $deltaLongitude = ($Longitude2 - $Longitude1) * $toRadians
  $latitude1Radians = $Latitude1 * $toRadians
  $latitude2Radians = $Latitude2 * $toRadians
  $x = [Math]::Sin($deltaLongitude) * [Math]::Cos($latitude2Radians)
  $y = [Math]::Cos($latitude1Radians) * [Math]::Sin($latitude2Radians) - [Math]::Sin($latitude1Radians) * [Math]::Cos($latitude2Radians) * [Math]::Cos($deltaLongitude)
  return [Math]::Round((([Math]::Atan2($x, $y) * 180 / [Math]::PI) + 360) % 360, 2)
}

function Get-MarkingRole {
  param([string]$Layer)
  if($Layer -match 'ARROW|SYMBOL|BIKER'){ return 'direction_or_facility_symbol' }
  if($Layer -match 'STOP'){ return 'stop_bar' }
  if($Layer -match 'CROSSWALK'){ return 'crosswalk' }
  if($Layer -match 'YELLOW|WHITE|LANE|DASH|SOLID|DOUBLE'){ return 'linear_marking' }
  return 'other_pavement_marking'
}

$lineSource = Get-Content -Raw -LiteralPath (Join-Path $OutputDirectory 'pavement_markings.geojson') | ConvertFrom-Json
$pointSource = Get-Content -Raw -LiteralPath (Join-Path $OutputDirectory 'pavement_marking_points.geojson') | ConvertFrom-Json
$rows = [System.Collections.Generic.List[object]]::new()

foreach($feature in @($lineSource.features)) {
  $paths = [System.Collections.Generic.List[object]]::new()
  if($feature.geometry.type -eq 'MultiLineString') {
    foreach($multipartPath in @($feature.geometry.coordinates)) { [void]$paths.Add(@($multipartPath)) }
  } else {
    [void]$paths.Add(@($feature.geometry.coordinates))
  }
  $partIndex = 0
  foreach($path in $paths) {
  $partIndex++
  $coordinates = @($path)
  if($coordinates.Count -lt 2){ continue }
  $start = $coordinates[0]
  $end = $coordinates[$coordinates.Count - 1]
  $midpoint = $coordinates[[Math]::Floor(($coordinates.Count - 1) / 2)]
  $layer = [string]$feature.properties.Layer
  $markingRole = Get-MarkingRole $layer
  $startLongitude = [Math]::Round([double]($start[0]), 7)
  $startLatitude = [Math]::Round([double]($start[1]), 7)
  $endLongitude = [Math]::Round([double]($end[0]), 7)
  $endLatitude = [Math]::Round([double]($end[1]), 7)
  $anchorLongitude = [Math]::Round([double]($midpoint[0]), 7)
  $anchorLatitude = [Math]::Round([double]($midpoint[1]), 7)
  $bearing = Get-BearingDegrees -Longitude1 $startLongitude -Latitude1 $startLatitude -Longitude2 $endLongitude -Latitude2 $endLatitude
  $rows.Add([pscustomobject][ordered]@{
    placement_id = "line-$($feature.properties.OBJECTID)-$partIndex"
    source_layer = 'pavement_markings'
    source_feature_id = $feature.properties.OBJECTID
    source_part_index = $partIndex
    geometry_type = $feature.geometry.type
    marking_layer = $layer
    marking_role = $markingRole
    start_longitude = $startLongitude
    start_latitude = $startLatitude
    end_longitude = $endLongitude
    end_latitude = $endLatitude
    anchor_longitude = $anchorLongitude
    anchor_latitude = $anchorLatitude
    bearing_degrees_from_north = $bearing
    source_angle_degrees = $null
    source_elevation = $feature.properties.Elevation
    source_color = $feature.properties.Color
    source_hidden_flag = $feature.properties.Hidden
    placement_confidence = 'published_geometry; positional accuracy not stated by publisher'
    '3d_placement_instruction' = 'Drape the complete source LineString on the chosen terrain; use endpoints only as an orientation summary.'
  }) | Out-Null
  }
}

foreach($feature in @($pointSource.features)) {
  $coordinate = $feature.geometry.coordinates
  $layer = [string]$feature.properties.Layer
  $markingRole = Get-MarkingRole $layer
  $anchorLongitude = [Math]::Round([double]($coordinate[0]), 7)
  $anchorLatitude = [Math]::Round([double]($coordinate[1]), 7)
  $rows.Add([pscustomobject][ordered]@{
    placement_id = "point-$($feature.properties.OBJECTID)"
    source_layer = 'pavement_marking_points'
    source_feature_id = $feature.properties.OBJECTID
    source_part_index = $null
    geometry_type = $feature.geometry.type
    marking_layer = $layer
    marking_role = $markingRole
    start_longitude = $null
    start_latitude = $null
    end_longitude = $null
    end_latitude = $null
    anchor_longitude = $anchorLongitude
    anchor_latitude = $anchorLatitude
    bearing_degrees_from_north = $null
    source_angle_degrees = $feature.properties.Angle
    source_elevation = $feature.properties.Elevation
    source_color = $null
    source_hidden_flag = $feature.properties.Hidden
    placement_confidence = 'published_geometry; source Angle convention is not documented'
    '3d_placement_instruction' = 'Place at anchor coordinates; validate source Angle against imagery before rotating a symbol mesh.'
  }) | Out-Null
}

$rows | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $OutputDirectory 'pavement_marking_placement.csv')
$summary = [ordered]@{
  line_features = @($lineSource.features).Count
  point_features = @($pointSource.features).Count
  placement_rows = $rows.Count
  spatial_reference = 'EPSG:4326'
  geometry_authority = 'pavement_markings.geojson and pavement_marking_points.geojson'
  generated_utc = (Get-Date).ToUniversalTime().ToString('o')
}
$summary | ConvertTo-Json | Set-Content -Encoding utf8 -LiteralPath (Join-Path $OutputDirectory 'pavement_marking_placement_summary.json')

