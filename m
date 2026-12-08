Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747242;
	b=VAlxTsfirfqLcpRO2Xpqd2RCvIQn57bV6UDlWGS/bJPV71k9D7sDweYySluzJp++OL6P
	 Lv+T2hFgL1Tn/YOQyjwGYgK8W/t34TwjwDEf4k7hC52DyLom0+0n8WEZBZesfVaY0Pp43
	 fNbb0KmedzB1us1VN7saAi9VEBMi+6GXv1cdxny0eh3W9BwHxt2YNORtjkPAMUv1egyPO
	 v9L34xOUzD2oZdt1iL30dVy6hmDErGTgUBtMSkm8+jKl3G2CQmUN2NGMRXt6ubPrEeTwO
	 SDgD/MxQwd1vpKRSku6wVjya6vrV3IEOOQepgDClmYHw9n5R1bIOdLSBp+Q515kctVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=mrJ7fPhLSLKjZ/0RHUciJNAywE4sZrc7JSrr8u9j+jFzhfH9rtmqi8Xupr/VT+fHkdmz
	 0ABJx8Bp1joVQgG5tovpGsMCWhg13+oJn9ulOCK2ThqLuMgkpmZ7kqOqdibXjez3mlLp4
	 17qIev6vqp6FLJTCmjunBzQFkvMrPFMl039knRWtan5nSDRSAsouycY2EsE/Ff/EblaUg
	 vjIP7sK4L/7n6tQn0vaTjxEeLHNtXKqcUQVdQHg/GCCMoxc1MuJ1w5AMd+sU8/9IcrKBq
	 TIgXlVpE7JoRonGfiz2EZL/KFdCJ3Re2zZUpFbEMKKOHR0olMfwAI4KpIk3iBZ1tS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9JiEi3v;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43595606A335
	for <containers@lists.linux.dev>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43595606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9JiEi3v
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso1065639241.2
        for <containers@lists.linux.dev>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=P9JiEi3vk782S1VZJpYKaOKjwGZ17HGdVqMfv1MNdjFCE2PwlBro/KKGcq+N0kDQwL
         nJzGAOaV/5YXlt+O9g+O59MOwRtp2TXRdNFd0v7Dp+OOHNGcMA6Xs/CTXWrinyRHOnAl
         jKTr1/RKoNrLlfVQhEAohVJrMGAq5qNaL/c/jKbVmIYvN4ZQXiom4NVrADOuV8mPo6VS
         nQC8DpxOA/HOTZJu5fyKwv4POZd2UeLjQEPhvwDNl3MUvnibnpnYCz5GEL1iARFHA27i
         CeUFvJF4QjCxh5hUXyo3iohu6Q6RxzQ+Vrn0AgEbSZYZiZCMSEEqnY/96I7pUdHgZyC6
         AFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=SK/GF0y3gs0Jj0WjffTEqsGuAO0+DdezDXarP95KYZ6NcN/IImZO37RhdagWctlGEf
         w5I2y8EYLaq/T0RbKIByx1cMJj5EVee4d125JCC9ebUgN9gnI8A4ignvypV8hQsrWBar
         s3rGkJ3+EWdJadUz886+qshb3jo3UToSLJCubDQz3zhGQCVgIPWL9azlnMb1x0XZVQsC
         n/jTbHyqE5mgvKyRtEew7RNE9D1n82wrt02/brS0X3Za5olJ3FZxbRLz9FtGeWaQcRfd
         /xDcTkBANLj8xs4cvK2kFWGH83bch0NMoij2IJJxTgDD+knDBL2ud3qhThDRWFeVdKRU
         3B+w==
X-Forwarded-Encrypted: i=1; AL+hErFI7RvHvtzhZ3DJ4NiGiTo76sU6BFbo32w9f57dbbNGZ8xCcEvV0ALlYI4u1y3T0XL9GUuSKsB9CoYL@lists.linux.dev
X-Gm-Message-State: AB4q+uF4qnfEPFNe+uYot/9KJUd+fl+wqM9Jsv6fELtL2wdHzRxyyGfX
	kMyb4jVoo4AICaAcHT6dVa3mNgcs7dWjsC08E49CG71KsCp+goUnaoLt
X-Gm-Gg: AZFdTZc2p4jMPa4GdxxbQ1f6KZkhBljEquLRNQmBEAsJo6LuCHvXfucEF3kWGZ5ouue
	CuidiY29ugpTfnl4ot3WjvLnD09MtviRNya9dzJzbjBkvCR5WuUPSXj4WLoyBKnmhVqr8aiR2Bp
	E/yQQh5nOVd5UC1AXFmwETDU27BhANZ5PVNUj6tOpsRZxl9NL8XV7M957jcO+leaZauRd+8PVRa
	cHFS8NLQ8fWAQCXi2dJ6H/mGFWm7pcKuwq/Hh6FJnQIN0UKsPcxcA6nPdfqPZpBuyG0WSCwU8p5
	2UOwL/TZdce99ojuDFkCNeJRFJNKiR1U6L7yhmFpHxG6BwmoxtykXlSOfR8GkUUJ4KUWwMn1azd
	nY88q+d7wmZ4Km32ct72F29h7TlCibOpgK1uA1qwGFykJ7wT92gLIfdQUWjBKae8ZUmrr+Wevg6
	iXFN7MusOjkyFkAleq0km4LGzaihXI2P3JfJtOK4+n9ULQH/7omfQ9650NvS2UeBNqTwcb5u/Lg
	DLymR6tndfKzjDeNePOxYJq/d/I0MxZx0bXpYnSeEY8wFzsTOGJxTpr1ziNgxGr/0nagZ7CBh4D
	LE34bkb/sqXj3ZBqxQ5OOkbck9zF0LFbICla03fcdCAqUJ0mWs3vdhaNoo0NKlxntcSh9zfKKnC
	kygWO/EcJPJZPnyNhPx40+TIZwflZYyoM7iUj4v3AA+E5A23jHOnPNu4kZA==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.
