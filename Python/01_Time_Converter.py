def convert_minutes(minutes):
    hours = minutes // 60
    mins = minutes % 60

    if hours == 0:
        return f"{mins} minutes"
    elif mins == 0:
        return f"{hours} hr" if hours == 1 else f"{hours} hrs"
    else:
        if hours == 1:
            return f"{hours} hr {mins} minutes"
        else:
            return f"{hours} hrs {mins} minutes"


print(convert_minutes(130))
print(convert_minutes(110))