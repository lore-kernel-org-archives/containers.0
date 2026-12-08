Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769033;
	b=143SXAY4lOYyfYgOi7vwDShyrSnv9mHMMYRTmko0iW/jjCqvjyxhEpd+dUp2Y65FxSuP
	 dMqOKAU9PBR9Meyq37eigxuOMapsth16kkXyxY1XjJN5TffHa7CbmvPs5mmnWA+wI6KeZ
	 ybTHwKsk0N+PRQMjMiqeNw2pynf4H875BSgoY/rrkF2MVY1yWk7r6XsXmHTMUtDoYq+Pn
	 ijcCI5anNlmzvUwJSvPhTS3nXAfH+h56HmrliWo4rWJBd4Oxt5T06tVZ5lW3+YhVy3Tm6
	 VkkUunv2kfLgqnaf7hrlHtm/ueF6NrpOLQyDP3QsljQdYCQVbpYZZgzHAyv1pkLlMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ho2vO5BCd7zNGQnrcROdNVSY3XcoYcRiHoVSd+vBMxY=;
	b=qSQdLGaYJ84ggFwfBhPhVXNhm2FpmWTKPUHN72ulBWHoVcCUGe2OSD5c4za1B5cSmHA4
	 aIAgw9sR8b9dHdQT+TPitl+vVidJbDKp9MWFOYgFW8bG8vk04xoQcUQEb+m3WUjL0O/5b
	 o9VkOaMtBcFpaAaCz0Pbh5sV1+0DpJx7EpWbd4mytdKmnUELLsebkmN5ombcFYZHr6NjM
	 yCC1P0DhggftwxwfTkO2dyB3b95uHzSSDkcYP40O+mnC0U9uBa+bX3/KCjpZFfkKTxUcz
	 4O6b3Olp1kbXMea7gf23YFwIxJZlEjsmmUcAhhCf8NK/4SgIfjpKSKw0DWSKFqNbOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOejBpq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D94E3606A31D;
	Tue,  8 Dec 2026 22:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOejBpq3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AB9BE1F0092B;
	Tue,  8 Dec 2026 22:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769033;
	bh=Ho2vO5BCd7zNGQnrcROdNVSY3XcoYcRiHoVSd+vBMxY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oOejBpq3REsSx8Xv8aTSHq1Xv8m528K71vLZSTH3/aVeAvSphntnMsuiy2DNJsNIh
	 RVMHy8ltn3Y405hCDOrtXmVM1c9lcm/dCqZSm67ADL+G0rWGFKzIIMmtToLo+qAvNc
	 kw0tvo4YQOA4aPdO/AQ7/XjXnzH+JkbKm2li1ZCAexaNUUyHIKynhXvd5zlHRRkMMw
	 lUqptvClx32qES4yMJZ+K26del1QMrFD5fl/AiB+MhORCDJ6OLa4m/FzFmF0TKqZRe
	 nteJlL9DiCodHGo5/fOYPs2ozcKgHTEqgMPfnCmbFiWkyXONgpuGcqsboINPSbMbPJ
	 LXO61Si9Lw2QA==
Date: Wed, 9 Dec 2026 00:30:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axiFBSrKLr-Waw6X@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue, Dec 08, 2026 at 03:57:13PM +0100, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
> > This is an outcome of my own analysis, which I'm quite happy about after
> > all this, as I could understand the role of Cells finaly, and harmonize
> > the architecture accordingly. My personal take is that the sum is better
> > than its parts.
> > 
> > This is a pretty good ending for this season. I think, despite the mayhem,
> > it was good that I took this to the end up to this point. I would never
> > have been able to understand Cells as well as I do now, and get is
> > value, if I had not gone through the rabbit hole. I'll just leave it
> > there.
> > 
> > Hope this provides some insight, regardless of standing point on this
> > matter. The definition of Cells can be freely corrected as I just wrote
> > down my informal understanding of it.
> > 
> > Thank you.
> 
> I think you now sent 5 revisions since a human last replied.
> 
> Please stop sending new revisions until you received some proper feedback on the
> approach from relevant maintainers.

This is something I conceptualized already early this year, time has
gone, and there's still no suitable tool to patch these issues. When I
saw Cells LWN article I realized that container management comes first,
and let's see a few years more... I got fed up to the situation, and
thought that if no one bothers to fix the toilet, then I'll have to fix
it

I think with the current AI madness giving 8 moths of window to have
others their own solutions is a lot in such an urgent issue.

What we absolutely cannot do is to handcuff the management goal and
security goals. We need a faster path for legacy patching.

The code surface of runfd() has no formally any obvious top subsystem
maintainer. And since I based this a lot on SGX experiences and this
was never taken this far in 2019, I have very few others than David
than myself from who to ask. I think it was better that I did this
semi-offensive mode just to spark some fresh thinking.

For the independent NS features e.g., NS_SET_IDMAP they are of course
have a maintainer but they I still decoupled from runns().  It moves
the arrows in the sequence diagram fully to the left lane in every
IRL softwware package I tried to patch so a practical LLM sec
problem provably attenuated.

Br, Jarkko
