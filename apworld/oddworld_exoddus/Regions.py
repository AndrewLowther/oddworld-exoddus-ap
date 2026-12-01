from typing import NamedTuple, Tuple, Dict

from .Names import RegionName, ItemName

class OddworldExoddusRegionsData(NamedTuple):
    connecting_regions: Tuple[str, ...] = ()
    game_id: int = 0
    access_key: str = ""
    needs_mudokons: bool = False
    requires_regions: Tuple[str, ...] = ()

region_data_table: Dict[str, OddworldExoddusRegionsData] = {
    RegionName.main_menu: OddworldExoddusRegionsData((RegionName.necrum_mines,)),

    RegionName.necrum_mines: OddworldExoddusRegionsData((RegionName.necrum,), 1),
    RegionName.necrum: OddworldExoddusRegionsData((RegionName.mudanchee_vault, RegionName.mudomo_vault, RegionName.feeco_depot), 2),
    RegionName.mudanchee_vault: OddworldExoddusRegionsData((RegionName.mudanchee_vault_ender,), 4, access_key=ItemName.mudanchee_key),
    RegionName.mudanchee_vault_ender: OddworldExoddusRegionsData((RegionName.necrum,), 7),
    RegionName.mudomo_vault: OddworldExoddusRegionsData((RegionName.mudomo_vault_ender,), 3, access_key=ItemName.mudomo_key),
    RegionName.mudomo_vault_ender: OddworldExoddusRegionsData((RegionName.necrum,), 11),
    RegionName.feeco_depot: OddworldExoddusRegionsData(
        (
            RegionName.slig_barracks,
            RegionName.bonewerkz, 
            RegionName.soulstorm_brewery, 
            RegionName.feeco_depot_ender
        ), 5, access_key=ItemName.feeco_depot_key, requires_regions=(RegionName.mudanchee_vault_ender, RegionName.mudomo_vault_ender)),
    RegionName.feeco_depot_ender: OddworldExoddusRegionsData((RegionName.feeco_depot,), 12, requires_regions=(RegionName.slig_barracks_ender, RegionName.bonewerkz_ender)),
    RegionName.slig_barracks: OddworldExoddusRegionsData((RegionName.slig_barracks_ender,), 6, access_key=ItemName.slig_barracks_key),
    RegionName.slig_barracks_ender: OddworldExoddusRegionsData((RegionName.feeco_depot,), 13),
    RegionName.bonewerkz: OddworldExoddusRegionsData((RegionName.bonewerkz_ender,), 8, access_key=ItemName.bonewerkz_key),
    RegionName.bonewerkz_ender: OddworldExoddusRegionsData((RegionName.feeco_depot,), 14),
    RegionName.soulstorm_brewery: OddworldExoddusRegionsData((RegionName.soulstorm_brewery_ender,), 9, access_key=ItemName.brewery_key, requires_regions=(RegionName.feeco_depot_ender,)),
    RegionName.soulstorm_brewery_ender: OddworldExoddusRegionsData((), 10, needs_mudokons=True),
}