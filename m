Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617466;
	b=yMlLW/jdqIDdNsSoDRduBwvGs/YTuNNApyj5LA8GB6rPJ03juq5OOiiPqF6EN2a/zthz
	 EwDRE3j3kaGvLdLqSRvWg8v1l2HcW9Oz+KUuPAjZVGsH1aaUROUjg5lTD9HjXXkzksdiS
	 r9iz2KUDKm/sSGXZH2qDhL1wfArPWpY5GoiWMbbcDJxQAMjIhu36PfGcUEeJdvGSj7cLA
	 7sHb3dSOEBieV/nJwAqIc+y1PPXJyAjHxnP56mkdIyKRr2ixOgy6pwj1LqeiYS8yQcfeG
	 cDclHngdqVn4fGir6e6rsPV3b7SKjLoB/S4OxwJv5kzjeaFra95bapqISv0pHCzuFgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=YjEPAwgTo2lndUYREb7eJgFLDmRuaMrtl0dAmGxiQPxgIXv9SQFS97nT7L+jPW4XzANa
	 6p9is55WHpUO4EuHAWeaePa36MhHfWQ7aTnD3bG+VDvinKsOEBLf0QZcbto9Ct8yZW6gf
	 +qfKWePgODf+yMKsLVsAE03Cs0fBzNSZOd9MX3Ma8yJSMBQLguZmpJ0/Y2ftOBwSBnx/Z
	 SJO9jmxuxfCYrtD8pm+Uu+JbmZezqt55FivlxScS94U/6bOUlel4wPiE946mMcseV4lMF
	 8AJns66SAyzUx6Fk6e+9Ve6HCYbexLLJEx5RSLhHDTZjFLrvct4TUrdrRL+0GGzatbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lK+RgioD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCC6606A32E
	for <containers@lists.linux.dev>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lK+RgioD
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1946078e87.3
        for <containers@lists.linux.dev>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=V45CHazIz7mMPZSmd+0U9Zh/N4sxN9egiEclokWlRUNw8EOQIf4MOrZpkB0jHROE6z
         1LsQN96+xilMK9at/I5mDKhulIKurvwKqJzJ2lhaBem3oJ8qMlQkXuOkniCvB+bhBLfJ
         tzbO3gpaqoPRnVbWRKsUyHkTXzP6tFUrVbG8ltyDdGqgqfebRZmqwOl0xtJqMLCXnOjQ
         eS2PKDAgxkvXFr3q2cvZGMlaQZjMdG57iTe6gl+bdzW2r8L9eG3p20J03HDQUo8OAIW+
         b/0FTOk93Fkxf0GMQcFOA3G2vXpGwKDU1kGyp4H97WT6w/XBX9HRwfBB7Bb/5AI9ERbF
         vIuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=UotoAq5J4V53pDeftRgFAvhpjizZtfDoOeNdSzZtzII=;
        b=i+y3k44yEDge8YbV1TnG731/MLUILIeUAhF3RwHgAPXvUuO/EWWDNqoRqKnsbM7/T5
         NIXe8MSxohT8+4rSrCJb40b7XcgQ8zBRzTC5u+6tD1VwoLBNX/2che8mxnTIIJjAHi2E
         8VUlDhuXGmK9lgLYMsYGG2X1IDysbCVJHEi1HIPPfjgBrBfPpUDGX6X/HYxf70o4wagj
         3uMBzYLYKB1RUJS3ZJH3bMp93e676paDOlvEA+Q129ZQD5bfSLENZLYypHhMiWjPqJtq
         5q3HegdlVFteus95QvLsQgsXxPEH52rw0LrCY9vZP17fURg7IfRt056O2wkErYDGSP26
         h2QA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=lK+RgioDWpeRSj0djLrHkS/i/mJJQpF80IkDrlDNuOfe5mRa5vShUhyxtP6iCXkKeC
         Akdq9rClN/tCK3Vuj6g9iphtrR1FkMMFTNIyMxRyAZ99eH6bdnJ6Sysm//9HQqhdyLKr
         9NXugTO06/KSz3bi5KmciPDfAy/VRqqVY4S7H7fPEl3xanm1UzZmReoKAEizqKoHTfeH
         xCijx5NwxBdixtu/css+JfnU4sIGz0zpc0F3tEOx564dmm2Nqonyr2IWTzqSMjpsl9D6
         PAuJquBsVPbGuWUgaNGf9Nqs+Cwjs60XOH8sYfafl1O22GWX+Pi4Ghp3Q+D0X9HCK/5o
         Pm2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=MKqq6H6KVvdUNULFJ3rQD1iR8pJsU1oReugmJd/fv2MeTlEvv1fahG06YwqJK3XCkC
         jQvImuFYkRDABEv0bjQOcmrCbhpk84bVokehgv1pe3D3lRXuHRCC8RJlkUqh9k8Urjf9
         bdcLJlibKnOe7qqezT670MvcG/jcmcigtQw6Is84CZyqkRb7aNcTj4pDx6IOIs2oASl4
         2h7H9k1fBUS/1KoUyuUP3O/z59eF1sSg1sOeYX5o9bprA80Np70RqpZnejH74vpUky2x
         CGahpijDVblTKipJXUnpb71rkGKQTIixQolPs9tvWbe9HMgKiNFKYm/2Ei3ETLqX9cDj
         chcg==
X-Forwarded-Encrypted: i=1; AL+hErGGqQb9JmeWrtsuCwqhccs4XuMfvuCTCmOZGbWHEcPT8So1idY5J58jSYXdxj3w8/0qgP2pC3LSrUnH@lists.linux.dev
X-Gm-Message-State: AB4q+uGyaGZamfot0zRSnS8APMpbvdqgSRiuwlF8nWVGQiG/yHwSKMUr
	NMOes8Yb7qykGcpPbw3npcHE8BsQT6pn0zxU2Dk0euF+wd6KwuchNeYlxEveDP2pxWPWc0o43Eg
	bRIWF63zjub4KyF1fPE9J8CU6xFJfjHt6kX09RtyH
X-Gm-Gg: AZFdTZfU7tLoMduaeMHq5h3AmaY96WFXatrIVfE6+wUGFG57srWtPDyMT1T6c6gIATC
	XjZagxnxoTR0npyqh16eXeNg3edc6v2PifX/eilFh8T8ORz40V0fBSBt7NU7WPBUgEz77lbmvsP
	U7rhbNUrfZSVuncm5cvXhebxusWhT6MjNbLMV1CMVq4vYQ4UgBduiV7up6WXzaR1AUlOsG2bPi2
	Y97YgaJdcoIhRNhCDtWtLV7oYV58svihb5pCP7vz1N0KhIGJ/qQQaqfXCWgKGGoDEF2bgxI0kjm
	+vjczkj8NM04YPy1zloRaJDqMVbD2+v7MAavvw0Nh4Z5uZ4Yk5w3aZ3Ttn3F7+TwCbtiu2tspTQ
	ReuhiOFmgK+rFSs8VQB6zH4BqkbvR7kkcy0DWQyJLcjYyH8WN8E3Z7fTF
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
