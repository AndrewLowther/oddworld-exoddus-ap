from Options import DeathLink, OptionGroup, PerGameCommonOptions, Range, Toggle, DefaultOnToggle
from dataclasses import dataclass

class DeathLinkAmnesty(Range):
    """
    How many deaths before a deathlink is sent
    """
    display_name = "Death Link Amnesty"
    range_start = 0
    range_end = 30
    default = 5

class TotalMudokons(Range):
    """
    How many Mudokons exist
    """
    display_name = "Total Mudokons"
    range_start = 1
    range_end = 300
    default = 60

class MudokonsRequiredPercentage(Range):
    """
    What percentage of Mudokons need to be saved
    """
    display_name = "Mudokons Required Percentage"
    range_start = 0
    range_end = 100
    default = 80

class LevelKeys(Toggle):
    """
    Whether level keys are required, e.g. Mudanchee Vault Key, Mudomo Vault Key
    """
    display_name = "Level Keys"

class PossessionChecks(Toggle):
    """
    Possessing each enemy type on a path counts as a check
    e.g. 
        Possessing a Slig in Necrum Mines Path 1
        Possessing a Flying Slig in Necrum Mines Path 2
    """
    display_name = "Possession Checks"
    default = False

class SecretMudokons(DefaultOnToggle):
    """
    Include the Mudokons in secret areas as checks.
    """
    display_name = "Secret Mudokons"

oddworld_exoddus_options_groups = [
    OptionGroup("Gameplay Options", [
        LevelKeys,
        PossessionChecks,
        SecretMudokons,
    ]),
    OptionGroup("Goal Options", [
        TotalMudokons,
        MudokonsRequiredPercentage
    ]),
]

@dataclass
class OddworldExoddusOptions(PerGameCommonOptions):
    death_link: DeathLink
    death_link_amnesty: DeathLinkAmnesty

    level_keys: LevelKeys

    possession_checks: PossessionChecks
    secret_mudokons: SecretMudokons

    mudokons_to_save: TotalMudokons
    mudokons_required_percentage: MudokonsRequiredPercentage
