Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164727;
	b=GJEbQm6dkW34TdlEyKKYdnIE8Kb521w4r3SJ9lZ+BcSzu0JUPl78fxFiz0IGOSNvRmtw
	 fta5c1WswnTTn4AJnttFFu+EodNM8Gw3GEq6JHLtvx6NFO57Q8xNEt4WhOraGJuiqgP8y
	 NBwn1x1WqG2wt2fOxFxuHtFFykgEUnk9ZZcuE7izF2mQNuvYO3gSloAV27bxjiOQFs5D6
	 eLdu8R5Uhj/OcnqkmK01pXEuCb7vLMWaPcIRXZI8n3LklfFKdPN59NNxmuFoVOikuk4Xt
	 rIUUV/xCBHxqJXZAwflum9CPiQ5df0uJ6c8h37jivzpwudvrCFQhHaAaoPnfMmdbM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164727;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XmvmCn29jZ6ZlufnTzFCjEK0kWph4oINBxdLdl0eijs=;
	b=HrqAeNjC8o2ZPbcJRYrqKa/1jZbL10ax7OaJMYwa/mjCISs5gs2s79BiBIdk02sA/6cs
	 p7tifD6j8eOBjoYZ9kuGbJ1xzgYmcn8/95io6ZF1ahJ08+tKsXfxP6x2T4VJrlewicsRz
	 MVLOr/X+cAT+2E0gCme6Z7E+fVWrq3AP8wdHJS0u6rckFO0JPpuO6RXrhJ8FxrApZAnkf
	 k/leTHftKYuffsadvJbUCf4+3UgkODBKfbQeOv5riuVtFWfSE1xkx+zoTj6KYYMufRuYI
	 NcyNYkG++XLJ3Xv1VxWbtDS3C6Njg4MOMkUcv+ucdAemouG0Wdf/uUYRXn9qqMPhbhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYgv6crv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC17606A325
	for <containers@lists.linux.dev>; Tue,  1 Dec 2026 22:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYgv6crv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B331F00923
	for <containers@lists.linux.dev>; Tue,  1 Dec 2026 22:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164727;
	bh=XmvmCn29jZ6ZlufnTzFCjEK0kWph4oINBxdLdl0eijs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gYgv6crvY8K2zNzbnRk6e9g11Bk45vdRG0Q5UtvVfe9XO8PCpIAR+GdGytRwc/k7a
	 BpeFnZYa7Cn1MZVuQ5UO9T93nW7EcOPiDG7k9FQnwCN1KD+tmZb/Uz/ljwFmcHluq5
	 SFDAL6ABR7Q91MuLbm/gyodWfKRJj6px4dMPSdyrJpRC7MkfW3snY/yOomW1m+85Sl
	 XGPSjeJ8B7ULatltypff9ky3zUDgb8bOs4rdKBNCUNlO81X7zik7FrtSwcxIKAh1cI
	 2e095vbUFKBvQJbnV0p99RS0O0qhpaQF3E+Y/G5c8zVbm3IlcgjB0qgITqz6Rj4xZb
	 5P+a6K3UxFNHA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso10686214e87.2
        for <containers@lists.linux.dev>; Tue, 01 Dec 2026 14:38:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZoev8qFIZ+r5KGdIuByu/kAGcAjIfHmxLRiMkUQaJ79UVfwB7ljB7Rbr1VLtyJCXI9OsrsEu3ooaJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9e2Go9V0HqfE4BjXlnkHubpJTWmD2oZyazl//a86CWqteRoGpP
	dy2MfXAQ8J0Opk0LvkxZey+fV659tTve8Ixk5D4tLmPZ98d7bzfqPuS3ke/NBjz2OfzxL5an/y3
	VFXw2bSiqXODJmXCPo5oMCZPN1H/riY4KmhB1CQQZ
X-Received: by 2002:a05:6512:1382:b0:5c3:2517:e864 with SMTP id
 2adb3069b0e04-5c32517e8acmr6861984e87.53.1796164725412; Tue, 01 Dec 2026
 14:38:45 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner> <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
In-Reply-To: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
From: Andy Lutomirski <luto@kernel.org>
Date: Tue, 1 Dec 2026 14:38:33 -0800
X-Gmail-Original-Message-ID: <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>
X-Gm-Features: Aa3M54rh0EyDI5rRcLo3Do1DkoveEXMNPnvQK9Tvg03bT0M2-IkVqmUpjvfHD9w
Message-ID: <CALCETrWV++G_o_NaThrMM7e4AQ4cduBC3bRuiCHpm3MgReW1Wg@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:17=E2=80=AFPM Andy Lutomirski <luto@amacapital.net=
> wrote:
>
> On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.=
org> wrote:
> >
> > On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > > when unsharing userns goes outside LSM (because there is nothing in
> > > the hook that indicates that userns is being unshared, so it can't go
> > > in commoncap).  Apparmor implements it by only allowing unconfined
> > > tasks to do it (and apparmor devs are welcome to change this policy i=
f
> > > it becomes useful).  selinux adds an actual new policy
> > > PROCESS2__CLEAR_NNP.
> >
> > Sounds decent. It's fine to add the hooks later.
> > Send that soon if you can. That doesn't need to hold up the other stuff=
.
>
> It's sitting here, with apparmor and selinux hooks and a test case
> (AI-written) that passes:
>
> https://github.com/amluto/linux/tree/clone_nnp
>
> (The code is drafted partially by AI and substantially cleaned up by me.)
>
> I'll send it out later today or tomorrow, but you're welcome to
> comment even before I manage to send it.

Reviewing my own code, there's an interesting interaction with
autokill and pidns killing.

Today, a non-nnp task can create a userns and pidns, then execute a
setuid program inside them (as pid !=3D 1), then kill pid1, thus
SIGKILLing the setuid problem.

And we have this:

        if (clone_flags & CLONE_PIDFD_AUTOKILL) {
                if (!(clone_flags & CLONE_PIDFD))
                        return ERR_PTR(-EINVAL);
                if (!(clone_flags & CLONE_AUTOREAP))
                        return ERR_PTR(-EINVAL);
                if (clone_flags & CLONE_THREAD)
                        return ERR_PTR(-EINVAL);
                /*
                 * Without CLONE_NNP the child could escalate privileges
                 * after being spawned, so require CAP_SYS_ADMIN.
                 * With CLONE_NNP the child can't gain new privileges,
                 * so allow unprivileged usage.
                 */
                if (!(clone_flags & CLONE_NNP) &&
                    !ns_capable(current_user_ns(), CAP_SYS_ADMIN))
                        return ERR_PTR(-EPERM);
        }

My patch allows CLONE_CLEAR_NNP in both clone3 and unshare, which
means it allows the check at the end to be bypassed: one can
clone3(..., CLONE_NNP | CLONE_PIDFD_AUTOKILL) and then
unshare(CLONE_NEWUSER | CLONE_CLEAR_NNP).  And then one can (in the
new namespace) elevate privileges and send SIGKILL the elevated task.

I'm thinking that this isn't a problem (except with LSMs, and I have
that covered).  So I actually suggest relaxing the rule so that
CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
allowed, mostly for consistency.  (I'm less comfortable with it
without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
least the way I've structured it.)

What do you think?
