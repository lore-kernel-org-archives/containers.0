Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935030;
	b=DnzNyRA1+Aqtv9gSQ0a8MwJyCJiBX+4mqVn2NW+u+9sGL/pWGDysbeL2nKOt5JZ4vjrw
	 my5mrGUHx+as61ZzMu/L9YSN0RGjJCgMj4RU9IJNCzD8SBH8ZJtVZxliOkzGqfKJg227x
	 m755fE1/6cpG56pAkuvLLKdksxk4ff9M0UuwEnnTI5DDTJu1AnypFq9xhMaa8YXZqF9l9
	 P4fiwYpA/Sdgb6YE0AYh/44qgRyWF435JU3Q/OYFJsBkdcAmYJ3u9vn/o9IG871BYTLEg
	 Z0abUcbcTUw3AxQ0c3kQLdyp4jJTYNzcxG5hBQFHhAnbbfCAv6lh53xsYSnuZGPLJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935030;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J9kBmYqLaNIIn0omuBhlvpvMwngkxn+ePmtB35K6FSo=;
	b=bGC8W3S6DZQGFoyvDQ8BlkdAjDXlG1XuuDFiWTjfFvWxdTmLQ45z51N6TqInSU4WPIWI
	 ac1t3e1Vn4CYPxROikDtO+2zHiHBSdu27A2R/iYjMMO1r3a3MyemPzh00rNejDGN30L3d
	 +kkbKdiVmp6BOQSwa8vXUNyETb+VqvP/hRWyad73fXgyouKraas8Dc/it/LUfOohKtzk/
	 CW2iszZYSIT4d6Rj02l7CCEmOVoq0TMUPYeqhk855qkVGko5US/J0u2xqXKhEpUGjnp2E
	 O+edQInxXiEw8mG45eq0N7FH9iC4YZgDwOPJPQ5wnqkbxo8UClQMsC/2xfe8TvCkLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL+n+zKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 45C30606A31A;
	Thu, 10 Dec 2026 20:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL+n+zKi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 087761F00936;
	Thu, 10 Dec 2026 20:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935029;
	bh=J9kBmYqLaNIIn0omuBhlvpvMwngkxn+ePmtB35K6FSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AL+n+zKiiHOH2RDvhl4yHd1bl7lyqcbM/l2be7Pg2xSQyz2eC+DDp6PmlwTfOkQ3t
	 1rGeWP/v0VKJcgr2gCnTyeZPN50AJx+qg4CKFAw0uAzJ5E1q292RpvmKkF4gjuMkiE
	 ke3h9QqozLY1pCA3VpBHEhSD4PZ17UFFaMM0hk+z3vse8A9O0fhiw5w7LWGxfGzm2u
	 aJTSSnf59sXlj1PVASXd+nn49K239lngyjwAN90lS72xvMFP8W+9ZXq4AQ5eF6uZi4
	 Gqyh2vTQ+dEVlT12vFZrJJf4axfeW/XkTZKAjOvWeTSDdoNKD0ptiNjpUGcTM6wJkP
	 aFtI5HdwiZbVQ==
Date: Thu, 10 Dec 2026 22:37:05 +0200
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
Message-ID: <axsNca3_e5hoHtJq@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org>
 <axit_jH7TaDSkzkE@kernel.org>
 <axiyJGxQSObSNuj7@kernel.org>
 <c37788b4-952b-4fef-a196-3ede47e4fb4c@kernel.org>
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
In-Reply-To: <c37788b4-952b-4fef-a196-3ede47e4fb4c@kernel.org>

On Thu, Dec 10, 2026 at 01:08:59PM +0100, David Hildenbrand (Arm) wrote:
> On 12/9/26 02:43, Jarkko Sakkinen wrote:
> > On Wed, Dec 09, 2026 at 03:25:22AM +0200, Jarkko Sakkinen wrote:
> >> On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
> >>>
> >>> I can promise to provide 8 month window for as critical issues as this.
> >>> This was the max wait-window.
> >>>
> >>> To have longer windows I would have to stop thinking or reading about
> >>> anything. For me this was more like a frustrating itch than anything
> >>> else.
> >>>
> >>> I would assume that it is very common sense to think kernel having two
> >>> tracks for process containment:
> >>>
> >>> 1. A faster track to provide tools that are considered but do not
> >>>    require anything massive for kernel that it already dos not have.
> >>> 2. A slower track focused on making the management of containers better
> >>>    and more secure. The faster track should aim not to cause any
> >>>    bottelenecks over here.
> >>>
> >>> Just with vim, patching Chromium sandbox took me 15 minutes, and last
> >>> time I've looked Chromium's source code was 2011. Trace derived
> >>> sequence diagrams for anything I put this on hard to not get in
> >>> balance. They look boringly same.
> >>>
> >>> This tells me that give it to bot and they can mass patch like hell.
> >>
> >> Try it with an agent harness. If you do use my tree over patch set for
> >> up to date version, which is just bug fixes because uAPI is good.
> > 
> > Cells is neither enforced to use this. My Cells example was to
> > only so what is imaginable rather than what I think it should
> > be.
> > 
> > There are two possible futures here:
> > 
> > A. Cells would use runs.
> > B. Calls would not use runs.
> > 
> > In the future B, it would be quite likely that Cells ought to be
> > for more data center centric use cases and fbrun() at the other
> > end. Nothing wrong in that.
> > 
> > Cells is not designed for what fbrun() is good at, and that goes
> > in the both ways.
> 
> I suggest to stop talking to yourself on the mailing list.
> 
> It annoys people.
> 
> To the point that I will put you on my spamlist if this continues.

I answered to Christian what I'll do with this but here's the
summary because I can give you heads up how this will continue:

1. Improve the test. I'm developing concurrent artificial runs,
   improving failing case recovery, as I want to simulate also
   that instead of collapse on assertion.
   
   I also want to add Cells into this over time.
2. I'll fix the bugs that come along. One fix was sent, due
   investigation of succesful run tho but it's a start.
3. That will as a side-effect likely mature this feature; or
   alternatively drive into conclusion that it's a no-go.
4. The main cornern is not good, enterprise use of namespaces.
   It's the large mass of myriadic, i.e. not high standards,
   use of namespaces, which is progressively cheaper to
   exploit.

This is "v13" of the patch set series. which leads to some mainline
bug fixes at worst at the other end of the spectrum, up to to subset of
characteristics making sense for the mainline.

It's good to maintain the branch, since feature is not huge, and do
generally useful QA work around the topic, and also as it is based on
non-conflicting choices with Cells, and can be compiled into same
kernel (by tweaking only syscall numbers and cosmetic stuff).
I.e., four test targets for edge cases.

Just heads up for the spamlist decision but this is how it will
go in the foreseeable future. In the process I learned a lot abot
Cell's implementation and I'd hope to see some integrations for
it but that's not my treat but I'm looking forward to try it
out.

Br, Jarkko
