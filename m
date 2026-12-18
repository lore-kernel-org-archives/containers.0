Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=mi5QY1EUB8tTQODrZPq/2HUUU0hj9uVK1MT+cxglNnEexd6vq738/Csw3tjGt2QUOd2d
	 DirVwGL1zpSVCQ3NQ0Lj69Jyfm3za1k0hjbev4RYCt05DUiV6zsSKa95u9GCOJzIYDmFL
	 qCynN2MD7CIIKEE1OmtE4bzS2UVIkBvEA4FJ7ECK6xKGUfhQ8d7vgYjxjkp7ogS4C5qug
	 IGgHjhKHbtLA/QMHluWW/uuoMxWAH1NAVZoXQDMLZEio7jtX4izJBBZaCTUZ+kkR63086
	 98evYmKKMTC5ak2FYz6UDxNVOckKG2Fqao1FKuq/sNiNVPu4eIS50sVA/7qgyjU5t3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=itPQe10WOgGonMckLRr2adyYCxPhmDIh6lcCNGAk8HPeZNZc35y57NW3XqYF6tJx+H6N
	 pDIF0UkDlt91s3AvtEUuYWaAWgzePd6njB0dTlmWWguDoKPuI7H/r1uK875MMAIU4SzYD
	 t7PaRaWkMdS1yffTWRdeUzB003OYYeTQjqFzZo8zMXyB2u+3PZx+0kUUKsf3tS8EZtoT2
	 2NWa5PaRBk0nECfqXzLo799P3ncKTwQUfuEfJC40xkm+9dVfBJtIjd4Dy/EXw0us+MfOE
	 NJcYLAnsIWJFHgkv9iB5ieHSq4BhPCpLg/YbyRtNMY1w0HNX2NpF3hVSEIRTgsR4aDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UdkmZajp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14A7606A333
	for <containers@lists.linux.dev>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UdkmZajp
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9215934a14cso22624326d6.0
        for <containers@lists.linux.dev>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=lejhU56nL7rmAiPBWuzEZtjKb0Z+9N2lnTeRdsFZNoKXpDU2dCvdx/ocdPyHi5LtZH
         njBpvw6oiyFl5VFIVWS2KR8Mo29rouwks2revy5iW162mzBZVb5x2awqSAimYgoD1tO/
         xEY6A3+0Myxq+/9BPQm8GOqhdmPEulgwo9kuZdKbbnl154Qkg7j1QItZhOp49wb3H5Ux
         AGsjq51gMQVri1ZBk8M+c2HtQTUGaFcBcUvvaawiEEP/OIGLn3/UEo1ONxE3bvUlOHio
         iSybJt45jwJvO6pYQNg32wOPDAZ8aaRGRUjK98Kx8ZGor4PisSY/Mlv3RNvN5geiZdSu
         VQ7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=HS9XZLBfcJk5VPmhMMwqpN1y2bGZfjFsLxFy+S5b+lA=;
        b=shxDm8xR+lWFjMK3OGPM31LrQ5N528LNb4nsBZHZdfnfImCfv+bIl7XOLkRAS3UitR
         xkyWRV8ySkaOSHD94L41VmVS3FhUFcQheNg5lgVxNrIsEywDTs5hs2J7UFcvAuAoiGrG
         Vyd8LgzS/tDEGjxmE7PMQDOiMkzlC4WOKuVJSlrHUz+By/gdXwUSf1dZPv+YE3dkmvmz
         uJWzD2Of1CEiecTGMAl9V3lRw9WH95dEPK+G3tAtSfnXNTOO4IHFoBQmE7ps+ILiIE7A
         yyyB24ArnPSFkkSvj2oR7nP3HfG6tPeXqToZyj1Ng86FxcFGDhculxRRYLN/BY5xt5iG
         jzUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=UdkmZajp109/ebaAap0h1CSrj1joPQCOxlU+jXu4MpszmZmi/aZswFLz00EULeOc6U
         iSmvyMoBjWLG3I0gFg72NiYl+gHWoBPUfgZMXRn1gniNqfWCpx+1hWP3fMQqmLsnJpCe
         rB2dEr3hi4mnUshVQlDfWSGHkB09o0NP4ngZIX7zIbtYw4WMBaTDqHOR+QlSYJehowg4
         Wn9uPVeA0+yuygJu2g86Leibci9hfMoYzrQYQEh6cHZrAYWfXJ0xVQWk+DDdPdKbwyDT
         bRMGGiY5yFr8w2xVgI+OXC6VAZ10ko40e4X4kJG5CtX32nifQ4zxScKDcctidmV+2W6u
         sNzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=TBHZ+gAbnm8TgkQb7z7ito+uxlXSSr7T6CAHFADRunNxZA9Ph5g0AYgjy4NmI6ahqQ
         +ZsMjZxWRtrjawQ3h8858XRQB9h8wINYFxiHdjpm9c0IY7Uxs6rg+3RC99NMQ4Tvhug4
         GwePxz95tPS03cnw099OUfVEVVPzwRZ0m+gO0qerB5Y1/V5GLT7G/Ks8ZVrvVYEZZt/T
         4QG7KR2zf8p2TqfbVkq4x9tYZoirx/4madwYrNeH7zJg4EsFFmYlHRs2/RnI/mVML1+h
         lwh43wQncouvK56gJ6QKgd70UFjtfiZx3iLg94mXucJEJHP+SXdjFfX1lm/c95JjBoKt
         DqAw==
X-Forwarded-Encrypted: i=1; AL+hErELREqbdrEq6SXT7awE1oL1/GG6tCd5i4gSRaylQsAQ0ZviXvp60Xi0w3etZT5uO8tJtSm6uDBHOpTa@lists.linux.dev
X-Gm-Message-State: AB4q+uHmBb4aq3rxk4XkCt4MlRppkpQUzkQMQnLs9iPKegjyCN/nMPAf
	j42nBUEaVFjZJ9BJbWUvLRecy0rwR10R0yxFQ/4u7EJ8tz4WNn3/bJTHYf1yhZXBOjVnbC0dkRx
	aBMso2/MAO+yWZxnJRvX8gkUzAqlS1QYCYqMUKO5VS1wAebsGhCDKYw==
X-Gm-Gg: AZFdTZeA9GnpBH+ZloxleASvXCIR3Waqc5WKVtBXQZALN/uagC3Kp4zVl4OGqD4v5lG
	4yz6yjvRElZTUEXRd9E+dAvQyrqeA7u8Y+NJlbHRMp89AA9YtUQ4bXXAsoN3QDMsGzdTGAJdE4R
	pQZ0OLLRJHTfOYSz0sKfcMlgOCwl3iyygJh20cZdaVNRw8SYW6I+HM7wto5WR/rzz0azBAfXJRj
	9LsYlI+P4mb/7/ah6JK71tHNtg1/L8rOWnSQYmI1TSbMYeObV1J3BLkON3XtsnorV3I3XSCBzSR
	Eef0aTXHrDE9OJMimF/0QDgV4bq4e0aru7hBmjYubiVsMnXkVN0HRJjX6Anv1aCjzHEDQ1OzZ1k
	louAUvMl4lKC2zZ92ZCCgtXdy9vGF1LuaOuXMatHC0u/lWEGngkRtqN171vpQb7A/aZj3zAjlWQ
	KF
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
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

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
