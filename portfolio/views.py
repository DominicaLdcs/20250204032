from django.contrib import messages
from django.shortcuts import redirect, render

from .forms import ContactForm
from .models import Education, Experience, Profile, Project, Skill


def home(request):
    if request.method == "POST":
        form = ContactForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, "Thank you! Your message has been sent successfully.")
            return redirect("/#contact")
        messages.error(request, "Please correct the errors below and try again.")
    else:
        form = ContactForm()

    context = {
        "profile": Profile.objects.first(),
        "educations": Education.objects.all(),
        "skills": Skill.objects.all(),
        "projects": Project.objects.all(),
        "experiences": Experience.objects.all(),
        "form": form,
    }
    return render(request, "portfolio/home.html", context)
