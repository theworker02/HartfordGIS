param(
  [string]$OutputDirectory = "outputs/hartford-road-infrastructure"
)

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null

function Invoke-JsonWithRetry {
  param([Parameter(Mandatory = $true)][string]$Uri)

  $lastError = $null
  for ($attempt = 1; $attempt -le 4; $attempt++) {
    try {
      return Invoke-RestMethod -Uri $Uri
    } catch {
      $lastError = $_
      if ($attempt -lt 4) { Start-Sleep -Seconds (2 * $attempt) }
    }
  }
  throw "Public GIS request failed after four attempts: $Uri. $($lastError.Exception.Message)"
}

$layers = @(
  @{ id = "road_centerlines"; title = "Road Centerlines"; endpoint = "https://utility.arcgis.com/usrsvcs/servers/5e016493f24e4875bbc919c063af4177/rest/services/OpenData_Community/MapServer/11"; description = "City-maintained, routable road centerlines with address ranges and roadway attributes." },
  @{ id = "traffic_signals"; title = "Traffic Signals"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_ATMS/MapServer/0"; description = "Public Works traffic-signal asset locations and non-network controller attributes." },
  @{ id = "traffic_counts"; title = "Traffic Counts"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_ATMS/MapServer/1"; description = "Public Works traffic-count locations and published attributes." },
  @{ id = "pavement_markings"; title = "Pavement Markings"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_ATMS/MapServer/2"; description = "Linear pavement-marking inventory." },
  @{ id = "pavement_marking_points"; title = "Pavement Marking Points"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_ATMS/MapServer/3"; description = "Point pavement-marking inventory." },
  @{ id = "bike_routes"; title = "Bike Routes"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Bike_Lane/MapServer/0"; description = "Published bicycle-route network." },
  @{ id = "bike_rack_locations"; title = "Bike Rack Locations"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Bike_Lane/MapServer/1"; description = "Published bicycle-parking locations." },
  @{ id = "traffic_calming_existing"; title = "Traffic Calming Structures (Existing)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_Calming_Projects/MapServer/0"; description = "Existing published traffic-calming structures." },
  @{ id = "traffic_calming_proposed"; title = "Traffic Calming Structures (Proposed)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_Calming_Projects/MapServer/1"; description = "Proposed published traffic-calming structures; planning status only." },
  @{ id = "traffic_calming_projects"; title = "Traffic Calming Projects"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_Calming_Projects/MapServer/2"; description = "Published traffic-calming project alignments." },
  @{ id = "sign_inventory"; title = "All Signs"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/Sign_Inventory/MapServer/1"; description = "Published traffic-sign inventory." },
  @{ id = "sidewalk_construction"; title = "Sidewalk Construction"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPW_Sidewalk/MapServer/2"; description = "Published sidewalk-construction alignments; not a complete sidewalk inventory." },
  @{ id = "hartford_city_boundary"; title = "Hartford City Boundary"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/PublicWorks/DPW_Traffic_ATMS/MapServer/4"; description = "City boundary used as the authoritative clip extent for supplemental state and community datasets." },
  @{ id = "bus_shelters"; title = "Bus Shelters"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/Bus_Shelters/MapServer/2"; description = "Published bus-shelter locations and public service-status attributes." },
  @{ id = "ct_transit_bus_stops"; title = "CT Transit Bus Stops"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CT_Transit_Routes_Stops/MapServer/0"; description = "Published CT Transit bus-stop locations in the City GIS service." },
  @{ id = "ct_transit_bus_routes"; title = "CT Transit Bus Routes"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CT_Transit_Routes_Stops/MapServer/1"; description = "Published CT Transit bus-route lines in the City GIS service." },
  @{ id = "curb_cuts"; title = "Curb Cuts"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DDS_ParkingSpaceAnalysis/MapServer/6"; description = "Published curb-cut linework from the City parking-space analysis service." },
  @{ id = "curbs"; title = "Curbs"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DDS_ParkingSpaceAnalysis/MapServer/7"; description = "Published curb linework from the City parking-space analysis service." },
  @{ id = "accessible_ramps"; title = "Accessible Ramps"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DDS_ParkingSpaceAnalysis/MapServer/10"; description = "Published accessible-ramp locations and assessment attributes from the City parking-space analysis service." },
  @{ id = "permit_obstruction_2026"; title = "Obstruction Permits 2026"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPWPermitsPROD/MapServer/0"; description = "Published 2026 public-right-of-way obstruction permit areas; personal/audit fields are excluded." },
  @{ id = "permit_excavation_2026"; title = "Excavation Permits 2026"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPWPermitsPROD/MapServer/14"; description = "Published 2026 public-right-of-way excavation permit areas; personal/audit fields are excluded." },
  @{ id = "permit_curbwalk_2026"; title = "Curb and Walk Permits 2026"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPWPermitsPROD/MapServer/15"; description = "Published 2026 curb-and-walk permit areas; personal/audit fields are excluded." },
  @{ id = "permit_curbcut_2026"; title = "Curb Cut Permits 2026"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPWPermitsPROD/MapServer/16"; description = "Published 2026 curb-cut permit areas; personal/audit fields are excluded." },
  @{ id = "permit_encroachment_2026"; title = "Encroachment Permits 2026"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/DPWPermitsPROD/MapServer/17"; description = "Published 2026 encroachment permit areas; personal/audit fields are excluded." },
  @{ id = "landmarks_points"; title = "Community Places of Interest"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/0"; description = "Published City community places of interest and landmark points." },
  @{ id = "civic_public_safety_facilities"; title = "Civic and Public-Safety Facilities"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/2"; description = "Published City fire, library, police-station, and municipal facility footprints." },
  @{ id = "building_footprints"; title = "Building Footprints"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/3"; description = "Published City planimetric building footprints with source area and perimeter attributes." },
  @{ id = "recreation_areas"; title = "Recreation Areas"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/7"; description = "Published City recreation-area footprints and available public descriptions." },
  @{ id = "parks"; title = "Parks"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/14"; description = "Published City park footprints and source-supplied park size attributes." },
  @{ id = "water_bodies"; title = "Water Bodies"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/18"; description = "Published City hydrography polygons with source area and perimeter attributes." },
  @{ id = "rivers_streams"; title = "Rivers and Streams"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/19"; description = "Published City river and stream centerlines with source length attributes." },
  @{ id = "bridges_planimetric"; title = "Bridges (Planimetric)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/15"; description = "Published City planimetric bridge footprints with source area and perimeter attributes; not an inspection inventory." },
  @{ id = "trails_centerlines"; title = "Trails (Centerlines)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/16"; description = "Published City trail centerlines with source length attributes." },
  @{ id = "footbridges_planimetric"; title = "Footbridges (Planimetric)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/21"; description = "Published City planimetric footbridge footprints; not an inspection inventory." },
  @{ id = "trails_areas"; title = "Trails (Areas)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/22"; description = "Published City trail-area polygons with source area and perimeter attributes." },
  @{ id = "sidewalks_planimetric"; title = "Sidewalks (Planimetric)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/23"; description = "Published City planimetric sidewalk polygons; not an accessibility-condition inventory." },
  @{ id = "driveways_planimetric"; title = "Driveways (Planimetric)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/26"; description = "Published City planimetric driveway polygons." },
  @{ id = "parking_lots_planimetric"; title = "Parking Lots (Planimetric)"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/AssessorBaseMap_PlanimetricsOnly/MapServer/27"; description = "Published City planimetric parking-lot polygons." },
  @{ id = "school_buildings"; title = "School Buildings"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/1"; description = "Published City school-building footprints; contact and comment fields are excluded." },
  @{ id = "paths"; title = "Paths"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/6"; description = "Published City path centerlines with source length attributes." },
  @{ id = "railroads"; title = "Railroads"; endpoint = "https://gis.hartford.gov/arcgis/rest/services/CommunityBasemapSubmission2026/MapServer/16"; description = "Published City railroad centerlines with source length attributes." }
)

# Exclude operational network-address attributes from the exported public bundle.
$blockedProperty = '(^|[_\-])(ip|ipv[46])($|[_\-])|ip address|password|secret|token|^editor$|(^|_)created_user$|(^|_)last_edited_user$|^inspector$|^notes?$|^image(_date)?$|^propertyowner$|^property_owner$|^comments?$|^emailaddress$|^primaryphone$|^webaddress$|^linkid$'
$utc = (Get-Date).ToUniversalTime().ToString("o")
$catalog = @()

foreach ($layer in $layers) {
  $metadata = Invoke-JsonWithRetry -Uri ($layer.endpoint + "?f=pjson")
  $idResult = Invoke-JsonWithRetry -Uri ($layer.endpoint + "/query?where=1%3D1&returnIdsOnly=true&f=json")
  $objectIds = @($idResult.objectIds | Sort-Object)
  $features = @()

  foreach ($chunk in @($objectIds | ForEach-Object -Begin { $bucket = @() } -Process {
    $bucket += $_
    if ($bucket.Count -eq 500) { ,$bucket; $bucket = @() }
  } -End { if ($bucket.Count) { ,$bucket } })) {
    $idList = [string]::Join(',', $chunk)
    $query = $layer.endpoint + "/query?objectIds=" + $idList + "&outFields=*&returnGeometry=true&outSR=4326&f=geojson"
    $response = Invoke-JsonWithRetry -Uri $query
    $features += @($response.features)
  }

  foreach ($feature in $features) {
    foreach ($name in @($feature.properties.PSObject.Properties.Name)) {
      if ($name -match $blockedProperty) {
        $feature.properties.PSObject.Properties.Remove($name)
      }
    }
  }

  $geoJson = [ordered]@{
    type = "FeatureCollection"
    name = $layer.id
    crs = @{ type = "name"; properties = @{ name = "EPSG:4326" } }
    features = $features
  }
  $geoJson | ConvertTo-Json -Depth 100 | Set-Content -LiteralPath (Join-Path $OutputDirectory ($layer.id + ".geojson")) -Encoding utf8

  $records = foreach ($feature in $features) {
    $row = [ordered]@{ feature_id = $feature.properties.OBJECTID; geometry_type = $feature.geometry.type }
    foreach ($property in $feature.properties.PSObject.Properties) { $row[$property.Name] = $property.Value }
    [pscustomobject]$row
  }
  $records | Export-Csv -LiteralPath (Join-Path $OutputDirectory ($layer.id + ".csv")) -Encoding utf8

  $fields = foreach ($field in $metadata.fields) {
    if ($field.name -notmatch $blockedProperty) {
      [pscustomobject]@{ name = $field.name; alias = $field.alias; esri_type = $field.type; nullable = $field.nullable }
    }
  }
  $fields | Export-Csv -LiteralPath (Join-Path $OutputDirectory ($layer.id + "_fields.csv")) -Encoding utf8

  $catalog += [pscustomobject]@{
    dataset_id = $layer.id
    title = $layer.title
    description = $layer.description
    feature_count = $features.Count
    geometry_type = $metadata.geometryType
    coordinate_reference_system = "EPSG:4326"
    publisher = "City of Hartford"
    source_endpoint = $layer.endpoint
    retrieved_utc = $utc
    export_formats = "GeoJSON; CSV; field dictionary CSV"
    sensitive_fields_excluded = "IP-address and credential/token-patterned fields"
  }
}

$catalog | Export-Csv -LiteralPath (Join-Path $OutputDirectory "dataset_catalog.csv") -Encoding utf8
$catalog | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $OutputDirectory "dataset_catalog.json") -Encoding utf8

$supplementalSources = @(
  [pscustomobject]@{ source_id = "ctdot_local_roads"; organization = "Connecticut Department of Transportation"; category = "State road network"; coverage = "Statewide; spatially filter to Hartford"; status = "Recommended supplement"; url = "https://catalog.data.gov/dataset/local-roads"; notes = "Annual CTDOT public-road network; keep separate from the City centerline authority and match by geometry or route identifiers, not street name alone." },
  [pscustomobject]@{ source_id = "ctdot_traffic_monitoring"; organization = "Connecticut Department of Transportation"; category = "AADT and count-station data"; coverage = "Statewide; spatially filter to Hartford"; status = "Recommended supplement"; url = "https://portal.ct.gov/dot/travel-gateway/roads-and-highways/traffic-monitoring-data"; notes = "Use the collection year and count method when comparing observations." },
  [pscustomobject]@{ source_id = "national_bridge_inventory"; organization = "Federal Highway Administration"; category = "Bridge inventory and condition"; coverage = "National; spatially filter to Hartford"; status = "Recommended supplement"; url = "https://www.fhwa.dot.gov/bridge/nbi.cfm"; notes = "Use NBI structure numbers as keys; inspection and condition fields are point-in-time records." },
  [pscustomobject]@{ source_id = "openstreetmap"; organization = "OpenStreetMap contributors"; category = "Supplemental multimodal network"; coverage = "Hartford municipal boundary"; status = "Supplemental, do not conflate"; url = "https://www.openstreetmap.org/copyright"; notes = "Useful for footways, crossings, cycle facilities, turn restrictions, and bridge tags that are not present in municipal layers. ODbL attribution and share-alike obligations apply." },
  [pscustomobject]@{ source_id = "google_maps_visual_review"; organization = "Google Maps"; category = "Visual coverage cross-check"; coverage = "Hartford"; status = "Reference only"; url = "https://www.google.com/maps/search/Hartford%2C+Connecticut"; notes = "Reviewed for broad network coverage only. Do not scrape, copy, or redistribute Google Maps data; it is not included in this package." }
)
$supplementalSources | Export-Csv -LiteralPath (Join-Path $OutputDirectory "supplemental_sources.csv") -Encoding utf8

$manifest = [ordered]@{
  title = "Hartford Road Infrastructure Dataset"
  geographic_scope = "Hartford, Connecticut, United States"
  snapshot_retrieved_utc = $utc
  coordinate_reference_system = "EPSG:4326 (WGS 84)"
  source_license = "Road Centerlines is CC0 according to the City of Hartford Data.gov record. Verify terms for the Public Works layers with the publisher before redistribution."
  privacy_note = "Operational controller IP-address fields were intentionally removed from the traffic-signal export."
  refresh = "Run this script again to create a new snapshot; source data may change without notice."
  datasets = $catalog
  supplemental_sources = $supplementalSources
}
$manifest | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $OutputDirectory "manifest.json") -Encoding utf8

