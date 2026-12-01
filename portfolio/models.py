from django.core.validators import MaxValueValidator, MinValueValidator
from django.db import models


class Profile(models.Model):
    full_name = models.CharField(max_length=150)
    title = models.CharField(max_length=150, help_text="Job title / profession, e.g. Web Developer")
    photo = models.ImageField(upload_to="profile/", blank=True, null=True)
    short_intro = models.TextField(help_text="Short introduction shown on the Home section")
    biography = models.TextField()
    date_of_birth = models.DateField(blank=True, null=True, help_text="Optional")
    place_of_birth = models.CharField(max_length=150)
    email = models.EmailField()
    phone = models.CharField(max_length=30)
    about_description = models.TextField(help_text="Description about yourself")
    github_url = models.URLField(blank=True)
    linkedin_url = models.URLField(blank=True)
    facebook_url = models.URLField(blank=True)

    def __str__(self):
        return self.full_name


class Education(models.Model):
    LEVEL_CHOICES = [
        ("Primary School", "Primary School"),
        ("Junior High School", "Junior High School"),
        ("Senior High School", "Senior High School"),
        ("Diploma", "Diploma"),
        ("Bachelor", "Bachelor"),
        ("Master", "Master"),
        ("Doctorate", "Doctorate"),
        ("Course / Certificate", "Course / Certificate"),
        ("Other", "Other"),
    ]
    institution = models.CharField(max_length=200)
    level = models.CharField(max_length=50, choices=LEVEL_CHOICES)
    start_year = models.PositiveIntegerField()
    end_year = models.PositiveIntegerField(blank=True, null=True, help_text="Leave empty if still studying")

    class Meta:
        ordering = ["-start_year"]
        verbose_name_plural = "Education"

    def __str__(self):
        return f"{self.level} - {self.institution}"


class Skill(models.Model):
    name = models.CharField(max_length=100)
    level = models.PositiveSmallIntegerField(
        default=50,
        validators=[MinValueValidator(0), MaxValueValidator(100)],
        help_text="Proficiency from 0 to 100",
    )
    icon = models.CharField(
        max_length=50,
        blank=True,
        help_text="Optional Bootstrap Icons class, e.g. bi-filetype-py",
    )

    class Meta:
        ordering = ["-level", "name"]

    def __str__(self):
        return f"{self.name} ({self.level}%)"


class Project(models.Model):
    name = models.CharField(max_length=200)
    description = models.TextField()
    image = models.ImageField(upload_to="projects/", blank=True, null=True)
    technologies = models.CharField(max_length=300, help_text="Comma separated, e.g. Python, Django, MySQL")
    link = models.URLField(blank=True, help_text="Live demo or repository URL")
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return self.name

    @property
    def tech_list(self):
        return [t.strip() for t in self.technologies.split(",") if t.strip()]


class Experience(models.Model):
    organization = models.CharField(max_length=200, help_text="Institution or company name")
    position = models.CharField(max_length=150)
    start_date = models.DateField()
    end_date = models.DateField(blank=True, null=True, help_text="Leave empty if this is your current job")
    description = models.TextField()

    class Meta:
        ordering = ["-start_date"]

    def __str__(self):
        return f"{self.position} at {self.organization}"


class ContactMessage(models.Model):
    name = models.CharField(max_length=120)
    email = models.EmailField()
    subject = models.CharField(max_length=200)
    message = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)
    is_read = models.BooleanField(default=False)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.subject} - {self.name}"
