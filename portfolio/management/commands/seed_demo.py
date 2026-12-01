from datetime import date

from django.core.management.base import BaseCommand

from portfolio.models import Education, Experience, Profile, Project, Skill


class Command(BaseCommand):
    help = "Insert demo data so the website is not empty (edit it later in /admin)."

    def handle(self, *args, **options):
        if not Profile.objects.exists():
            Profile.objects.create(
                full_name="Your Full Name",
                title="Web Developer",
                short_intro="I build modern, responsive websites with Python and Django.",
                biography="I am a student passionate about web development and technology.",
                date_of_birth=date(2000, 1, 1),
                place_of_birth="Dili, Timor-Leste",
                email="you@example.com",
                phone="+670 7700 0000",
                about_description="I enjoy solving problems, learning new technologies and building useful applications.",
                github_url="https://github.com/",
                linkedin_url="https://www.linkedin.com/",
            )
        if not Education.objects.exists():
            Education.objects.create(institution="Your University", level="Bachelor", start_year=2022, end_year=None)
            Education.objects.create(institution="Your High School", level="Senior High School", start_year=2019, end_year=2022)
        if not Skill.objects.exists():
            for name, level in [("Python", 85), ("Django", 80), ("HTML", 90), ("CSS", 85),
                                ("JavaScript", 70), ("MySQL", 75), ("PHP", 60)]:
                Skill.objects.create(name=name, level=level)
        if not Project.objects.exists():
            Project.objects.create(
                name="Personal Portfolio Website",
                description="A responsive portfolio built with Django, Bootstrap 5 and MySQL.",
                technologies="Python, Django, Bootstrap, MySQL",
                link="https://github.com/",
            )
        if not Experience.objects.exists():
            Experience.objects.create(
                organization="Sample Company",
                position="Junior Web Developer (Intern)",
                start_date=date(2025, 1, 1),
                end_date=date(2025, 6, 30),
                description="Developed and maintained web pages and assisted the team with database tasks.",
            )
        self.stdout.write(self.style.SUCCESS("Demo data created. Edit it at http://127.0.0.1:8000/admin/"))
