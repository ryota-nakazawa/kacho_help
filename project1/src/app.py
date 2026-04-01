from dataclasses import dataclass


@dataclass
class 集計ウィジェット:
    title: str
    value: str
    trend: str


def 集計を作成する():
    return [
        集計ウィジェット("パイプライン", "$3.2M", "+6%"),
        集計ウィジェット("受注済み", "$1.1M", "+4%"),
        集計ウィジェット("カバレッジ", "2.8x", "横ばい"),
    ]


if __name__ == "__main__":
    for widget in 集計を作成する():
        print(f"{widget.title}: {widget.value} ({widget.trend})")
