Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741854;
	b=VQjLNvH2ScXr9z4WjmgkiiZk05Vw/ySt66BLi+f0Ja9+x11JXHcvhgOLNEhJCh55TbYu
	 7lNl937G8JSD9R7jFpyBa4CJnveIvQKirl7/m146SnW1ZrLAI/7EZ74ijuk2jr7pVqvje
	 uCL+31PiWPJz+cjyWgfqSXvqRwFL9XfBm8v1pN4AEwISN8oS5cV3fqGAJbcJKx7xzM3qm
	 js11RTgY5hL0uk9IsB+D1qz+Z8tinm/bLLet1HZuqFBrBp5i60SVH/PkMhiICIN4Y8NMX
	 lJzcB1dlhrDB+vhv082KTIUAW53xw8qoM3U7ybeaPXawAz7pThWoDZMqDcChutYpKcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741854;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GiMhUsaWKQFHQx/XjJGnZNBfR3YwRRIx4qrLZ858il8=;
	b=NBiVeoGsryLTr/qigp92NQAPkHIRo9opjVGgEXOEZzV/A3tmUYqivXRudAQZbCvwZBhT
	 MzEVLfCBgXEhUU1bDUxwHdRpcb8D6oqVOiddbb7KehETiE7Y8ZGfXmTzv5LToh6cTNPTJ
	 bfx+E5/HItVc4GEbO0vVXH6vGDsED6cJlxhDl93uj2AZRnOC9KFjjfWGXPidwM4j0T9Ic
	 2CqfFIVIMU6hpZQmpWisiKz9Ec085p3sJ93iZJRfqasmT8qAlyIx2wGfB2Y0nqGNoD5ro
	 zeVjdeXsvNUXOkOFILptGpSEXJIa0R15TusS1eNOdvIDppSBYJcl3Ll3acAY0SkEdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClurdtNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A268A606A31D;
	Tue,  8 Dec 2026 14:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClurdtNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317E51F00936;
	Tue,  8 Dec 2026 14:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741854;
	bh=GiMhUsaWKQFHQx/XjJGnZNBfR3YwRRIx4qrLZ858il8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ClurdtNJ78YWXJ84KSVib5EV/IeKcfpVeirJNH3CZtrjTwEv8wNjegFWtBtBHr847
	 gWM8bFh8dgybuQcHq5m2keJVJ3ck0Y/bVLo0s+/7gaT2XD1vnydJOXaUXk06Nic+sA
	 BC3SMWjOHddOAFMjURYdkIYhfodLK92CDYI0zOPcwtjP8VoQo980/aQi/h1K9R9hq9
	 rlLoE5vRvxtjJkdfsjuH1ssvG68IHFmcdp125qxzivkmZoTNmjYA6kHg+5lSxgBN8c
	 Y8uyOr8E02mvLV+rezQvIshtMXaBjiGibf77POPF+6B8EF/dFYOBE3NMbP7if3RV45
	 JSwbstNgYi+xQ==
Message-ID: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
Date: Tue, 8 Dec 2026 15:57:13 +0100
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
To: Jarkko Sakkinen <jarkko@kernel.org>, fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
 linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alex@amutable.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Alexei Starovoitov
 <ast@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Andy Lutomirski <luto@amacapital.net>,
 Arnd Bergmann <arnd@arndb.de>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Ben Segall <bsegall@google.com>, Christian Brauner <brauner@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, David Howells <dhowells@redhat.com>,
 David Woodhouse <dwmw2@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Eric Biggers <ebiggers@kernel.org>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 Giuseppe Scrivano <giuseppe@scrivano.org>, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, Hugh Dickins <hughd@google.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Ingo Molnar <mingo@redhat.com>,
 James Morris <jmorris@namei.org>, Jan Kara <jack@suse.cz>,
 Jason Gunthorpe <jgg@nvidia.com>, Jeff Layton <jlayton@kernel.org>,
 Jiri Olsa <jolsa@kernel.org>, John Johansen <john.johansen@canonical.com>,
 Jonathan Corbet <corbet@lwn.net>, Josef Bacik <josef@toxicpanda.com>,
 Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
 K Prateek Nayak <kprateek.nayak@amd.com>, KP Singh <kpsingh@kernel.org>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Lennart Poettering <lennart@poettering.net>,
 "Liam R. Howlett" <liam@infradead.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Matt Bobrowski
 <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
 Michal Hocko <mhocko@suse.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, Mike Rapoport <rppt@kernel.org>,
 Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
 Paul Moore <paul@paul-moore.com>,
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
 Peter Zijlstra <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Valentin Schneider <vschneid@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Yonghong Song <yonghong.song@linux.dev>,
 Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
References: <20261208144501.1176622-1-jarkko@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 15:44, Jarkko Sakkinen wrote:
> This is an outcome of my own analysis, which I'm quite happy about after
> all this, as I could understand the role of Cells finaly, and harmonize
> the architecture accordingly. My personal take is that the sum is better
> than its parts.
> 
> This is a pretty good ending for this season. I think, despite the mayhem,
> it was good that I took this to the end up to this point. I would never
> have been able to understand Cells as well as I do now, and get is
> value, if I had not gone through the rabbit hole. I'll just leave it
> there.
> 
> Hope this provides some insight, regardless of standing point on this
> matter. The definition of Cells can be freely corrected as I just wrote
> down my informal understanding of it.
> 
> Thank you.

I think you now sent 5 revisions since a human last replied.

Please stop sending new revisions until you received some proper feedback on the
approach from relevant maintainers.

-- 
Cheers,

David
