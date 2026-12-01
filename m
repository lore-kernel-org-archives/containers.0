Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796163479;
	b=yZqpIJttS9blv2WKwWQQIlvW8Acn/NZPbP2+b1oldm2UjnkTBho17bf6gBGfgz3iD/Sw
	 0B8CnBN5v1k4A2WNlq/HJA/vz0wgRtoJDw7YmGneMLwl2FZNKZsRQ1LCQx7wpso9wZfVL
	 1xC+r2m6X4mLhdGof1fF+hVMzZ9LAscdSG/ZFmvgUhjR61WFZsTxR63YleHHA3HcGMtHi
	 ZvSZOPsldmwcZ2LGCbonYWl++ozSL3i5UYOGPzakpJy4clx7xwMBfcdfnylikc8afB71d
	 gazfUbDhrtcR54A7h1nKEqGpXAiVnx7nRHRPcLI8kynZndbt5H9D4JabYQu4SezgvRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=R35RySlp8APWh6BKfrSBDXiBgaazgWUkODJvGvHwIQGs3994jz6dYc+byvduGDQPwD3V
	 B+tdFYFkJoV7NUnrGXJT1sz/XdGyipB0Rz+Lvy47pnhMU+RHMZzxQLxyNfTOOIuiHNtdD
	 TGylaflmfTF8F+n+ePwG8TTC6hosLEyAYjOwr5uSXoOx7CIAPNoRZoXGzoiAEY/pXGxVK
	 1ZKRP2RZSBeiZZBtayxuwXVkipwFrrKiAcOVw953bIojDC0GJU2L1VEAtj1THi1QXAbXR
	 WpQ/tB/Le5OUgGcMJiE0p26o4PJwiRfKctd4+KG3TMbe3AWV/w1di0NcEJ7eztqCD6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s2QD4LeF;
	arc=fail smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C38606A31A
	for <containers@lists.linux.dev>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s2QD4LeF
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adef977ad9so92382591fa.1
        for <containers@lists.linux.dev>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=oeSivp7X/sqU6TtBqqR4H7BNOpfI6rPsErDXdDHlCzZB7/pUhhliO6NcTxIjwSCJg8
         eK6DWS1VgH0XOut4SKrh/UBPeFkUMPMnvzWBknevNYK4seVkmuShb0vlWLs2UmwIN/vS
         OThe8ZakqclfUTRxNoDlCfgShF5n/avlASowIuwxLmoKLrA23JGx38ozHXjiIPeZf/VN
         W2W+udbXRrbcD1BF1BLHoN3yWIwwTHW0pYcjlDjJguUe6Mkl97C7uENSHhRm9XoTWmi+
         rGOcBHJaH1Sqw9B3FEzVtcasvR6aeitPEwB5F/8kl++SoLYXCx4SLhA6T7SluqNd1tIs
         c44Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=gP3itPwXXNoJFT1N2DtZbjgv0GjvPe3BpV1SDmCken0=;
        b=cRXTmLUgoHfamoEgE0nd/DHyoVA2DzEX5RV+rP00vEmAYFZ1yFTlsQ8s58R6gFFj2k
         aJMn9RVVENngbAHxk8FSM433p5AQPcNmEe4uwTlp1Dv6vS/T0xLHn9iKFPgIP2N/phiI
         qUx4L830SLp7dNHLMBVjXk8CzPgYXdqeDMpmmaE8RhYqQF7q3lxfwiOUX3vWXkbSKmyq
         hAk/95SFqj/GHbbtSf+za4SEONzntJKgUynWRjr1wBdCjTFr+i1gFcaUoYLbrjouDpie
         9zJQnIFdsg/dth7WNONT8tqdmNSCO+ridP2N1AJExtxqI/K3eMQ5ZdGkKMDLUcfhhfzX
         hJhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=s2QD4LeFIFc25+8W8OeEmDJHfbBMFkWobNd1hwhrbOYiQaQF/YSSyUUutfLXzb0Bl+
         xl/ieOqkS2fOolzJZUCKTq5+18P7gz1M0cYex3bSVw9WFW5fW8M8sl8Rm5m0pOOBJvTs
         USq98L4xXENDVJ+19UVhuy8MnGdafidKjLKyx2cDkkP2B6QN91FEwZNHDr6GLBtWtNFp
         XO/hJqTsYKcj974SWR7O1va+ymh3CuWCK+aIDOM88Q9GLBXgRaOcKYpLzUNGobKMEFDS
         8xOUkCg0LoLeFipIgaMjYgkQuyWgP+qg26wtJUz1TiLR+oR6X5wwvqlXE6teGVj2wj42
         c/Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=2Q1vW6Tp6HSYuXlx8e5Mg0gpSr0b3Z5Xo1REIV2qrsMP9lshJvRQo9fBKgijHsZAh7
         7K7jJuPTC5joqyL+Mbq1sL4Ck2pmooZGn2iAoKmdpUqiGptC5P4ZOqBtmu+dL/wmBMMz
         W4EEujb1tNsRfKkL/JyRy88Y6pE3CfFw+VxoRQ5NCiNL38T/xTfxq8IuBJgWZhXsCFdo
         IZa2J3JJAZv6VDMaugVdo7Le3s9jI92liYGhw2j6MQY6TP7wVZ/4bBztAW2k39QvSxbm
         rIPNc/N5drV4f13B6VKW4pFXsIBbfgoFOtC7aU+sdsK6V9TfgfBQllvEut0/T24FYdrh
         FCCg==
X-Forwarded-Encrypted: i=1; AL+hErEFAL+3uDSKasPTknd1wJDoHGqrXSoWBG7JVMzPXZvEuemqamJ09+kT/KT7zUHv5AVyJ5ViGlqJUJC9@lists.linux.dev
X-Gm-Message-State: APuU4Z9zTHMvJ9r7ThuAKc6bAskLcAPmjbhFXn9u1ZG3rM+/rL0mbo1M
	XW8en2UYf1NKqioxojcPWlLvYy2tIohNPdU2CmQhwd0AdN3nOX6Xq2IWhIZ2p7hXXJouwodApN9
	z+ANgvyRYA36++c6zd0W3jiJZmQd3AjUuu97ftuxH
X-Gm-Gg: AZFdTZfXheQGo8CMZWtEl+si6RXSYuoIyKO7tOcEpUMX5hz7l23aQsFOgl8ozflFHFL
	uy3bZBh9YDLiKD+IAybW2vLrPGlPeyiwmzI5kM6/J8APvqYOvuZGUhp7YxlrYrYw0pyzxXZ8AF6
	32gi0jO/rpSWCxs7GaemLQpHfRQdNKl1pgryEIdhdjgf/IxDMl5InQdThjaTJ6FgVfkRcWuxXM7
	kJEXtsyXEdDAJDPc8ggS9RLY2UFmmFH4Ldwmouob4V2APtcnnKqsewXj6t6eyR3jaZ4fyxNtuZV
	igpxzk9zYvEefIaVmiMSY2WBSBJNBKcbV+zLIVu3J6c0RY0So9IjISP3DKdmPuCx3pCfG0NSNjy
	XVAzZ1OvNudyrARfLQAVldTLOoG4eRWJUIA==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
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
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
