"""Индекс для поиска дисков по названию."""

from alembic import op

revision = "0002"
down_revision = "0001"


def upgrade():
    op.create_index(
        "ix_lab_disks_title",
        "lab_disks",
        ["title"],
    )


def downgrade():
    op.execute("DROP INDEX IF EXISTS ix_lab_disks_title")
