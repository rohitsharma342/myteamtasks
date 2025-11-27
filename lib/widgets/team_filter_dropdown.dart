import 'package:flutter/material.dart';
import '../models/team.dart';
import '../utils/theme.dart';

class TeamFilterDropdown extends StatelessWidget {
  final List<Team> teams;
  final Team? selectedTeam;
  final Function(Team?) onTeamSelected;
  final bool showAllOption;

  const TeamFilterDropdown({
    Key? key,
    required this.teams,
    required this.selectedTeam,
    required this.onTeamSelected,
    this.showAllOption = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.textSecondaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Team?>(
          value: selectedTeam,
          hint: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.group_outlined,
                size: 16,
                color: AppTheme.textSecondaryColor,
              ),
              const SizedBox(width: 8),
              Text(
                'All Teams',
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.textSecondaryColor,
            size: 20,
          ),
          items: _buildDropdownItems(),
          onChanged: onTeamSelected,
          style: Theme.of(context).textTheme.bodyMedium,
          dropdownColor: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12),
          elevation: 8,
        ),
      ),
    );
  }

  List<DropdownMenuItem<Team?>> _buildDropdownItems() {
    List<DropdownMenuItem<Team?>> items = [];

    if (showAllOption) {
      items.add(
        DropdownMenuItem<Team?>(
          value: null,
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'All Teams',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
            ],
          ),
        ),
      );
    }

    items.addAll(
      teams.map((team) => DropdownMenuItem<Team?>(
        value: team,
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getTeamColor(team.color),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                team.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimaryColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      )),
    );

    return items;
  }

  Color _getTeamColor(String colorString) {
    switch (colorString.toLowerCase()) {
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'red':
        return Colors.red;
      case 'teal':
        return Colors.teal;
      case 'pink':
        return Colors.pink;
      case 'indigo':
        return Colors.indigo;
      default:
        return AppTheme.primaryColor;
    }
  }
}