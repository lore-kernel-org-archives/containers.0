Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921676;
	b=OwHbEUzPgZi7WGI/GtHoeowJqevOgxvTRXp1U/PpCjCWnJyxKLm9JCALzFkedEjzPAEf
	 rrOl4eN4N64h7jYSrghqnEeT2xGnwx8JegzAsQnnJwOL8qXIItC7mypROZcYYtYTE8Ljy
	 hVS2Cp5faIjL9Ewl35Kcc6U6/QRUMWzG0al7sujfz0E/0aNgmqJAqM68tFqN7Woh3LIRb
	 r/1dvjn86iJLnvV4QGxnba+KQxZuM0DpagynqKnBMHM2Ae9YyU6Yp8ff78JZW39nbQKYW
	 uvrhTYSA7GQV5Kc7oZnvo3NxGL7GY+5cOiMafqnks+zOHR60gHONX9aL0h9oYxwdIcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
	b=43n/rxaI5iiFmxFhyuFExiq2tuMbUFPiK0P7MprmyCz6FlrGeD7uzU0/1p/63jei3ajZ
	 mDx3x9vKWxXTrv8vdQ0fTLoPbNlHMwK5jP9Ubx0DCvsjrHMInMcAKKDqwlK5fxDygD7cg
	 tK3l4+FE9c6Iba/HG99ncdU85BEw1LSEyiVhTlFS4v6biMQ3SNT41Db7z08YO4Qzj0ZP1
	 S4h7Zwju+QJuiVXxRDaDVyfMLoTFCmvld+rGujn5SsQbcsJSeUJbtoVnnbmWkO7s0ozTX
	 ksC0IJeflzl6qPMlF65eLg/7g8GKKkgHGlY7DihwCKOynhjw7jR4xKPzme/C+2CSmYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B6vm3unz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DAB606A32F
	for <containers@lists.linux.dev>; Thu, 10 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DAB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B6vm3unz
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b049886bb1so59001fa.2
        for <containers@lists.linux.dev>; Thu, 10 Dec 2026 08:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921674; cv=none;
        d=google.com; s=arc-20260327;
        b=JrK2jLpof14lQ+Wsl+VnHpcdi/lRq69s8v9hjBmO+w38YrnQvRh5TOYtBAo6pIYfP1
         qN/mQmch7CtQENgu9I2+l5SiZ6MSU9PTT9gh5ibrHVjidjWZxVWvug22eHO2yf9XsH8H
         cZ9H/8ElkzE/LkSiZ7/Cw2Ewg1Ozzlv3n7i3N8U4Ml4fY2ESS4SU7vm55WVABtSKRUQv
         QIT+5tPY1agHEyu9Rv514nFuqr5TXOfy++Qi/5F7PAxx2EBmoa2vWgq0++CTa1ddOpCg
         28xw3LHomRcE9olrGzep8fsFGC1CVOfaUNkwttbAHY0xkgOVb5pADa1Th48je+3L4Jm0
         94wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        fh=JfmJf3xlUEhbauKZtL6RF3HLyxe2BpOTjJ0Xs1wvru8=;
        b=BlQV/CzKC3nhc1NAFjXJH4D/1XQFNcKA5vqICICz5S5UlspS1c+jD3w+8MMfF39p7H
         TmkbLVHGUHfzcN18B5JmTkEQ5eRfiszQlrfMpOJgv+4u4/tsYU9wjNotndi7xZSEkuWw
         hhvkXKd06vU9kONrbzSv4j+UfEwK1NkE56MG+CLs4BsoMuSqWHGb1AN+81B/83xAW5JK
         XMvGiLeJFPzsor3yO+R66bI4W7cHvu2fSZ5K1DcQeqtt1FdPSWgwzsRdzgvyalWd61rN
         3CM9AX6jeYW0naGMezmqWIyv3aOorJJKGNsMGMPO1VYJ1zkP7pKctWHnI73+hegLKfGI
         pEgg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796921674; x=1797526474; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=B6vm3unzLcp4HYBNdl8T6ctEOd1OAKr5Bm03aprzsx6mgSn5Tyi+1d8zq7mEDFvPSJ
         zWuqyfI0QqMulk+SOIFiUmhQo7P+kTgBNlfFQKv3kyhzcheXwF4Y6AiqqRCr7P8339tY
         Umzrp/Wc7HoN/StGEYuB9Au6opqaraUG8Yd1uVNn5ai0Yt1nEDORaZwOYXQqdyn2cvzz
         HqXec7mXX31MLK/NVAG5iUGcnsiZ+V+N3HZRcOnafPqk+5sqhHlO9SO4uiX9i515LdCT
         5gvxmv43jD66M6EmMKHKS2CgPMCddEXeBkTlD9HbBKjyQO92ZHzIXqCn3vM+E6hXqvL+
         SUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921674; x=1797526474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=zww/nhJ2pRHRsL9gJclTBbrGA6+5jEn4VeW87EIul7fdho6TZAqhI8IokRp4FyMDdU
         hWbWQfpQaeErv2QxwbnWgPkHRJHRJ1FJ2at/uQASpM3KD5wbCOgHkeMlI70dob04N5+N
         FMRUQQ/CMXAhR2fAtkpwlMnv4guft9HDCdN5rq4nxoAdpR6cWt8G7jQ++tEv2TrF/9K+
         rKrGHIpFE1aP+RDeJbltPlCcZFMsZDsmAtvInbDf3OGJ7nRKP06bL7u1zJW+x66hpjFL
         gGbMCoHGJDXl9LhjysqT08lQXDSpPWlBjzqRmP28KILzn+RSmnAM/Xj15SYLrEYNRQDL
         6z9Q==
X-Forwarded-Encrypted: i=1; AL+hErF/rD3srg2OttWH6qCje9ib65u01zHN9GcMNJFb1YZOkRxfWDIt30K+ZDPFXn31IFEgWm4rpv59sqy6@lists.linux.dev
X-Gm-Message-State: AB4q+uGcovTkQYMTRSY7wDhqYzyWNwUu8S5XDVbNUbIMkcODv68ISsQv
	y7ADdkrYmd+6eqq3NHcafQPsZwClx/pFlTMwrvpMqZ5scN+7p/HCUDWrH7swvBGM+KJdJ1J2yLQ
	FaY9qg+EYSgImkCJPESEzKB6ZXaDebEdlRTN1sCbx
X-Gm-Gg: AZFdTZdXx0tO0/vM3hWldfhas1Ri6YeuT96IDtz/HO4/MlIIJR+7Ak5/6pxDPV6lOAm
	KrLPewdZprndyyFjhcjPAlqqHpxMOEtyqS4Yo7AOEfx7WNL2n2fbQkaSda6k9zGuF8jPUsliYH/
	OrwR4zucCA4Z3m342TarzE2vIN+5zQ1o0iskhTWWzpTOboaeJIZU6IeVnonpRoDMfBCNBvwz1SM
	IeIqzVmpdZxiOwZ0YSDp6YDx8Ltr5gZ+/PL2m+6Ut2xIm2UReojpuF6BGH3NgxLTeQI84nHMB2P
	XPj3Wa2ATkCjNJp7txMftGpAVFTP+G8IgAgpRgVcDkj+dyZ785eECvCU5QLhTr3ssrKSRPwY6Jj
	ypLThXWiMqTKyGjlbtVXyRV3ZP9zwydQg6mjot25MBKYXsmT0Ok/MUTs=
X-Received: by 2002:a05:6512:39c1:b0:5c3:5382:e57d with SMTP id
 2adb3069b0e04-5c3b4baba56mr1861780e87.60.1796921674191; Thu, 10 Dec 2026
 08:54:34 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner> <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
 <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
In-Reply-To: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 08:54:22 -0800
X-Gm-Features: Aa3M54qtDjlj5hSih-09BfoYjzGEPlAsx74bAoIYhEFO6y9h8U-5arXBrcNEZUQ
Message-ID: <CALCETrV1q7_3cWhjcCVxXQYYn72NPytHrkxeL9-AnB92Ap=ayA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Dec 10, 2026, at 6:19=E2=80=AFAM, Christian Brauner <brauner@kernel.or=
g> wrote:
>
> =EF=BB=BFOn Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
>> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
>> new bit using the existing capability system is straightforward.  I
>> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
>> have sort of the same issue as with NNP: there is lots of existing
>> code, including things that will live in containers, that wants
>> CAP_SYS_ADMIN and won't know how to handle having only a subset of
>> that subset does not involve having the literal CAP_SYS_ADMIN bit set.
>
> Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
> though. CAP_SYS_ADMIN keeps granting everything it grants today and the n=
ew
> capability grants only the subset.
>
> This means nothing that runs with CAP_SYS_ADMIN now changes. And code tha=
t
> insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
> capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up =
the
> container and it's on them to make sure their workload copes?

One issue is that some items in the list are things that currently
work without capabilities.  Very notably on my list is unshare itself.
But also ptrace and maybe clone_tree some day.  There is a whole lot
of software that assumes that all capabilities cleared is an
appropriate state for unprivileged software that should nonetheless be
able to access most of the subset of hopefully-harmless things that
Linux can do.

>
> And don't eprivs have the same problem, just worse? With eprivs a task
> has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
> is off. And since nothing looks at the capability sets yet can tell why.
> So with a split capability the task at least sees that it doesn't have
> CAP_SYS_ADMIN.
>
>> (Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
>> confused.  I even have a script that does that for reasons that I
>> consider to be utterly ludicrous.)
>
> --cap-add=3DCAP_SYS_ADMIN keeps doing exactly what it does today though?

I see it as a recursion issue. Today, I can do --cap-add=3DCAP_SYS_ADMIN
to do my one absurd Dockerfile line that needs it for nonsense
reasons.  But if the caller is running in a container whose host has
given it the split-off capabilities instead of full
--cap-add=3DCAP_SYS_ADMIN in whatever new bounding set we add, then the
code in that container can't use --cap-add=3DCAP_SYS_ADMIN, even if what
it's trying to do with it is something that would be allowed.

This is a little bit analogous to no_new_privs.  Right now a host can
run itself with no_new_privs if all its software knows how to work
correctly in that environment, but then no_new_privs leaks into all
containers, which is a problem and is what my other patchset is trying
to solve.  If we split CAP_SYS_ADMIN and fully disallow CAP_SYS_ADMIN
itself in containers, then those containers are forcibly operated in
an environment without the it they're familiar with set.

This isn't a fully fair analogy -- the host isn't trying to constrain
the container by using no_new_privs on itself, whereas the host really
is trying to constrain the container by removing, say, permission to
mount proc non-pidonly.  But with eprov the restriction only affects
container code that actually tries to do a non-pidonly mount but with
a capability split the restriction also affects container code that
uses pidonly but is unaware of the capability split.

--Andy

>
> --
