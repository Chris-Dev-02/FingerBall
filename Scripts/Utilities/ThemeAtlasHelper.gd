class_name ThemeAtlasHelper
extends RefCounted


const REGION_WIDTH: int = 755
const REGION_HEIGHT: int = 755

static func get_region(theme: ManagerController.Themes) -> Rect2:
	match theme:
		ManagerController.Themes.NONE:
			return Rect2(0, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.PINGPONG:
			return Rect2(755.916, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.FOOTBALL:
			return Rect2(1511.832, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.TENNIS:
			return Rect2(2267.748, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.BOWLING:
			return Rect2(3023.664, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.POOL:
			return Rect2(3779.68, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.BASEBALL:
			return Rect2(4535.596, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.BASKETBALL:
			return Rect2(5291.412, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.PICKLEBALL:
			return Rect2(6047.328, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.VOLEIBALL:
			return Rect2(6803.244, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.AMERICANFOOTBALL:
			return Rect2(7559.16, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.RUGBYBALL:
			return Rect2(8315.076, 0, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.MARBLE:
			return Rect2(0, 755, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.HOCKEYBALL:
			return Rect2(755.916, 755, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.BALLON:
			return Rect2(1511.916, 755, REGION_WIDTH, REGION_HEIGHT)
		ManagerController.Themes.BEACHBALL:
			return Rect2(2267.748, 755, REGION_WIDTH, REGION_HEIGHT)

	return Rect2(0, 0, REGION_WIDTH, REGION_HEIGHT)
