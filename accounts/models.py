
import uuid

from django.contrib.auth.models import AbstractUser
from django.db import models
from django.db.models import Q
from django.db.models.functions import Lower


class User(AbstractUser):
    """
    Custom user model for HealthData_Manager.
    Extends Django's built-in authentication model
    and uses UUID as the primary key.
    """

    id = models.UUIDField(
        primary_key=True,
        default=uuid.uuid4,
        editable=False
    )

    email = models.EmailField(
        blank=False
    )

    class Meta:
        constraints = [
            models.UniqueConstraint(
                Lower("email"),
                name="accounts_user_email_ci_uniq"
            ),
            models.CheckConstraint(
                condition=~Q(email=""),
                name="accounts_user_email_not_empty"
            )
        ]
