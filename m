Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=4cifQTxl9YuM4oEHWOh5OmWUtpFrChtsI+I+3M8mtqmS3ZB/39+S8F4CypGWaeg9m2T6
	 /bPfujCv/uEbPGOWhCMag00CdAyPAye0uqQ10R3X0ZkrStjny4+ZqR4FTA81+D8pLKmYR
	 hGgXjx8ZyuMn1r+vET/mtKXyPQlET/oFrcUdLyRuVyhcIMWPeF9MZkaXSW0LcfQuE6muQ
	 4gQo8mwUzo0D0TJbYAMsCm02csdkB+GSQYk4ahoeI+jhXXLFHyM2g/f++UXz1TvHbanLT
	 OtA3LAVkdYVdepO16oJqh89V/1W590oIgwZzlkfBZLFrcUuZ+rWFtwuZlwFcT/e0NDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=ccfciJVuVume64wTDn2VmM946Cdbim1IauQ0woM5W+uz99vixydidKIZ0dnfkSVyctLi
	 ly2pTUrK99nwU7qyeKvrISRfqzu5wO22MCh2K1RbzsIrIqrkxGYdblJmwQU2PODqx9a3R
	 I5/4cfJiNvPmpcCH7fh/GyszGp0JErDl5MCewtcdxIprwRM3V9/9aZ8DuemlP2H9VWjUa
	 aQDtWaVQ4nuYm6dG4nIY2ky1m8tSVBu3oZIuV/y+FbFIwcT+l1ab22DAebFA5FsdvZQpq
	 r/2RCrMHTnOZBhsu1FOIWiP4KhSN93tfU9zJFOxC6knQ2JPDAFP5vik9eUCr/SUzy+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l0n+PVK0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B9A606A32F
	for <containers@lists.linux.dev>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B9A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l0n+PVK0
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13156850d50.3
        for <containers@lists.linux.dev>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=r2B4Tjyfs87ZA6Tx0pajzXiVOTrGHH/ZeMc9HcTycIYa5T7pAvM8XEcOoGJoNXsQ4m
         3HDiLBy+Sb/q05V7GKt2fR8FrkTmh85wZ8h1h19n9/7Ml5OQbCJMLL5z+pXAqGG5JFzo
         wJZXTRE8cfgoUDFv6KHDY87TeSLG4dy0PeyAtQFpe56uzfwoHmkaKMyYKLSpyeO8ZYN/
         BGF5WwAXFcZfbUXdf4/oNUT8QuiApkSNEL1Lz8BvkfjtxAlQwPQZUbt3beGEMUrRxV+N
         sZwsVtlAPpk7VvuqP/SoaOzlBK/c1c12Uo/zIf2/4fkGpKn82RE7BhIrzD6mLxgr3zEA
         lVoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=rwLtf04jP7EZO8cM+4Fg1w9ylALFSUC8vqnNFOZEhW8=;
        b=S6N8QuvP9rBK1d/0hw96Oc9G8sW7qYIiEmWg3WXDLUcnbniLHbTmW5q9jCcrUVd+/o
         EwOwj4ZEZiIYaPQBXidlXh65eu/je34O+MGh6wLZd2bJaK4okrRSCnOKlgyykPQFUghu
         +9oBMP1JX+00Hhm6IPIFE3Pg5Aebug/xkBhiXckNOlxvTfSkka1FKyNESwSfw9Vcb3y3
         gaZyornQvbdqYUS02xllkcnYqZXpg7yOhYH6RDgE9C5anvdaKn6NJUzO4OMwwAoMOkMX
         oIUFFZKLxLSjQEp3RLviDvM4UXAW0F6cCcjlxAmas50v/gg9XPdUSMBX/HUgs2smTgSG
         JHmA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=l0n+PVK00ilp6v+MvpmSiPhIDcYEUa8kezj0JxMnAAl7jt2EXoeFdSAHHSDT8uYC87
         3KKcQOGGMsKxM3bMuOSVxF12a9/xmyY2wXZSunFjy1KpkvJFOrvz4cJSZZh+gDWZ64AB
         wb5esmYUqBiL1OpjQ5/E9thHJOZjxVmVFqeB92zMhM91G+oC3c1jjWPPEj7yF8oQpN3Y
         GlFRVnLKy7vZNdM0C4uJRxOTz2Wcjw5O2sYO4NQwfUOUGD+PJ7pBQbHKNwNS2a5sQLeT
         MySZ6f/OkH96z5c7YHhckGllBNoazANwBRYfQ+vHtUikt4rxvwH+VyrqbTZWbNmNMtb3
         caVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=vNV2tHzMde7T5bpdxp2GVyr8gi2D1ywOa9n29aFzLLf8wIOrvFtMk3YPYVN9K9DW8k
         K8xoN3LrKNvs7KPo7x7IUFDbfxQuA+rwe0nSUTKiIKJgY000ZkUdsr9DTnTYofl33xLm
         ImxCY/y4kQcXFc219ywaLBc9l2Mi9OZSnIBIWbb7ynudyiLoE2LMG02M1lvQNyqyxZ8d
         Jkla3jqxIgzyf5kJjaE3f8RRjTfNYIGfbxyMBo8ribsOvdbcO3XvuCO3gEgXTRLar/up
         81hYz0yvNGhcLVYlz8N6pOLMMKyyYllPaEIf2j9ndzcEvUIgXrKjlkps1Sb3s402tGEI
         nI+w==
X-Forwarded-Encrypted: i=1; AL+hErEcPOms7mnFqwdcyU/m8g2bSI4RBErJtdkDF4A0wVFusStMmDShyx+HbI6uf8gDUnaGqZEw0cJIT3jt@lists.linux.dev
X-Gm-Message-State: APuU4Z/E7CQMyTp7OEBUVgve9/vlMNmUxSZcause+l2MnrBhA4XHAJ5y
	i8JV8BnKLPvmEsCy5UaoL7dqst9CcLX3OSds/yExPCiDvul0qLShKC6ACwCQjW/APHqu7zQQkh4
	7/Ump+KWbRgLyX0hKWTraVvs1b9uLpkgAbQqQXXba
X-Gm-Gg: AZFdTZeoAwQqumI4DzGoBBwxGr8Mm70X630EVD+1rB0iGitsPtOQA787pnTf2XqZSF3
	DBgtNJ3vJV4Dmd2YLBkY84pqfkK4KFnJvJ6qsUxhJmutz+B1uRAri7mlsRp6Z+TgO6DBY0N6bRu
	tIfPJF97+LECuNx8v2ki9ZPs9xT+BQbykkMIdEkxGw5uzRvBLLEdvE5Qz1cj62Oog2PkfApzbN1
	Vt21gj7UXvBJl8Y9UuLXv5O4bImrM+euDzGJ4SY/ItQXO6cKh55p1dTTYHx3g5v16dD9jCE0tCT
	Fd0fdg4p2wvv/aLwQvrvpKbH8tqisigrlkMgohYJw2GCmH5R2f34l9j331Ye09/m1txh/4YWffX
	qTSRBua0vXtDN9vzSqsaADrqoN6XoycdussUq
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
