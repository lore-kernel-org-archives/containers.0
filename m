Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780584;
	b=xV9moC1DNw44TBX5ZS08rJk5vcbPnC8KwXY7WcSpZOpaROOefOrhjeriOA0WV4LVeayG
	 pKoZUS+b9AWY2ysAZZLwQlFYQK0OJsJKuzxkbYPTFf+Us3AuyKImjm5ebakvFLQIQHKXN
	 fZzO08wXkhAEPoJyXelHybwZWx5Y0mByjY0zFNIZxlrh2ICftEsrIAUlyHUf6WSnFK7I+
	 05FLmhz880cy6sQ7qXPRt3X2VJRvoIV0fKQaXAOO+AipLxzQaPy4GIZWPzahq+YfP1uBf
	 h9LN/K6Abbu0AAug23/LA7Pjxcze0lrQYMmAoYRvM76qpYnRQRE0xgF/Kze52oewgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aQKQfSsHlV90Z7WanqDHlPzqZfm5ZDyP2JrI8Lf6xcQ=;
	b=ULcL8jedhaOiEUs2yBpy4v2c58+SOpVXXXzpq/Cx6o14SMeEFg++YI810zmnuElavp99
	 p6H0r6CDz+DDBS6nbkzgd0KXd0sMVCNm1GW9wl1PLJDETKkgwdu5a1NU42180WxXu9U0C
	 gZzoQ/+JxCkGuSGtPy6KGn/UAaU8Qr2o0E9XlFeHm+U6hlMdjkbCfNUGN+VQI8v4iUk+h
	 MX+ruLUsQ/ZvPjj2KqPXR2Wj5i0C3rvs8YRxmNC0ydsydVwe5jT7KmvSxDLM+26GfXjj1
	 h4Mk0kDiTngHZn++07EYWXPg5YOjNkFp7hvXjv+svGmj+N0wPRxI61n5Hqi31QqgZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgFRZ+TN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3D164606A31D;
	Wed,  9 Dec 2026 01:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgFRZ+TN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0ECBD1F0092B;
	Wed,  9 Dec 2026 01:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780583;
	bh=aQKQfSsHlV90Z7WanqDHlPzqZfm5ZDyP2JrI8Lf6xcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CgFRZ+TN3hDJC7tiuPPzD7lb3tym/DWgZpe8EKqN03S2eWblpcG+ujOVOD1IUSCgr
	 FYhWrU8lQOWJs7cbJ9ZA8eUNziC28QOxuf61tpnVDIQSvdDGv1hiTPxNb9FT7uukIX
	 /qdjUy8uPAviTai76vpNtPL4SmiOo+Rd/6KkKIzkutG5kaVwdFCFlQodxFVgoWQatJ
	 4TdC5wRdU/fpFQeKuFSs+1vUhUVtPhTMEXRBH57ALu8UrznGOYkorIsrvJcsYtU27F
	 D+mAEgbK7hx7TXpFuK+cd7mcbh0EK0DUVzZBrKAB3JuLKfqIMuEMSSxH0LC42JPMWW
	 94Hf7tTVkcz6A==
Date: Wed, 9 Dec 2026 03:43:00 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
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
	David Hildenbrand <david@kernel.org>,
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
Message-ID: <axiyJGxQSObSNuj7@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org>
 <axit_jH7TaDSkzkE@kernel.org>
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
In-Reply-To: <axit_jH7TaDSkzkE@kernel.org>

On Wed, Dec 09, 2026 at 03:25:22AM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
> > On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
> > > This is an outcome of my own analysis, which I'm quite happy about after
> > > all this, as I could understand the role of Cells finaly, and harmonize
> > > the architecture accordingly. My personal take is that the sum is better
> > > than its parts.
> > > 
> > > This is a pretty good ending for this season. I think, despite the mayhem,
> > > it was good that I took this to the end up to this point. I would never
> > > have been able to understand Cells as well as I do now, and get is
> > > value, if I had not gone through the rabbit hole. I'll just leave it
> > > there.
> > > 
> > > Hope this provides some insight, regardless of standing point on this
> > > matter. The definition of Cells can be freely corrected as I just wrote
> > > down my informal understanding of it.
> > > 
> > > Thank you.
> > 
> > I can promise to provide 8 month window for as critical issues as this.
> > This was the max wait-window.
> > 
> > To have longer windows I would have to stop thinking or reading about
> > anything. For me this was more like a frustrating itch than anything
> > else.
> > 
> > I would assume that it is very common sense to think kernel having two
> > tracks for process containment:
> > 
> > 1. A faster track to provide tools that are considered but do not
> >    require anything massive for kernel that it already dos not have.
> > 2. A slower track focused on making the management of containers better
> >    and more secure. The faster track should aim not to cause any
> >    bottelenecks over here.
> > 
> > Just with vim, patching Chromium sandbox took me 15 minutes, and last
> > time I've looked Chromium's source code was 2011. Trace derived
> > sequence diagrams for anything I put this on hard to not get in
> > balance. They look boringly same.
> > 
> > This tells me that give it to bot and they can mass patch like hell.
> 
> Try it with an agent harness. If you do use my tree over patch set for
> up to date version, which is just bug fixes because uAPI is good.

Cells is neither enforced to use this. My Cells example was to
only so what is imaginable rather than what I think it should
be.

There are two possible futures here:

A. Cells would use runs.
B. Calls would not use runs.

In the future B, it would be quite likely that Cells ought to be
for more data center centric use cases and fbrun() at the other
end. Nothing wrong in that.

Cells is not designed for what fbrun() is good at, and that goes
in the both ways.

Br, Jarkko
