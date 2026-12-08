Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769804;
	b=VqatlPKbPIUiBurgxbkVS0umqzYHuMLujwvZj+rbkcXF659ZoiTTVlXV6sYJJdt+0+UH
	 VP/7NTQ5JR7thALmNREBuzKKY0jTKVh3fKhvLH6K1VbMmo5xyaYF7IcwBUjUybPMsADJO
	 i2lgETFbVBd5YlArTaxXdEWlDdC5fXtZhSvrGdsizfLG4iYgSAcfm+Tk26JRfeCXYNj3c
	 dcziA4ouLoIwhTX9VuOK9qk6fPd7tmIP36ptOSZe6kD00fkQnqsGOrPSVbViy38CXj1I8
	 aGbkmldYq+yQFzR2vX67ULynZoz/bjU6tF6ph39ZYYtPV1D7DCRd+FoUX3eCCFkuBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2BICrgxWT08oeicLETBk12MOmpDNxmpShP2EJ5hDak8=;
	b=ADzlAeHEXAatNzE6LgBiU+yT1kHG5W7Smgka5DyYE35qXWULXuWwWrVCbBOtQvPbcjM3
	 tAJgtHI5/6aQZlhlOOPyG9HgWvcGgBUZWUOCNbGUMZSeSMO60Yj5mkMTQ29/qyC6vg9WA
	 HGU01q7jaU0vZoyzDzzBjxIqZx18gqek1T6eUorRZqGyl5FF4u0r31JRm6SBTY+J8XE/f
	 rP2teTxsV7LdXE52KunMHEM2ifdzc1VHu0uvq7xdI8F+GngO+jK8vyy4vHwBxSlV12FFH
	 3eNHU6BXqwzfCKw+xSgMkWEecDgbxJ5Z5KJnBMTL4CzVl+CkejJiMTMlJuSoJ6zaVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M09Vnh26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9AF2C606A31D;
	Tue,  8 Dec 2026 22:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M09Vnh26
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 97B421F0092B;
	Tue,  8 Dec 2026 22:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769804;
	bh=2BICrgxWT08oeicLETBk12MOmpDNxmpShP2EJ5hDak8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M09Vnh26M/Q9ckrXCMic9giJ7TjWpQ2tPvH+FYOC+V7lPEL7amOhI1SACe/oOgjY/
	 VrLE9NU5Ekr0jcZKiITPn+FqtwWQJy5mtf5nbtJOdVFF5LsN+biwvq4Tu3ofGNFxfP
	 b0VBIkGyDTxWCZh3hbBqd3+01E75eW7xesSzV77YU+VWLlYscdd0EGm680tuDasb1E
	 +2/h5G7Fe1ZqXObOZNEz5366GRR0PUdH+KcJxdW90kDZ/SkuhYUUeN4T07nSax88Qf
	 x7aSXsVSa2/2ypn4Fo1XENw2UpdgCk75PSvQXBqq/P0ALIvv/kQMr50pLAwAlhV88Q
	 mKALSvA9uNPUw==
Date: Wed, 9 Dec 2026 00:43:20 +0200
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
Message-ID: <axiICL3p1qPeGI8r@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <axiFBSrKLr-Waw6X@kernel.org>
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
In-Reply-To: <axiFBSrKLr-Waw6X@kernel.org>

On Wed, Dec 09, 2026 at 12:30:33AM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 03:57:13PM +0100, David Hildenbrand (Arm) wrote:
> > On 12/8/26 15:44, Jarkko Sakkinen wrote:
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
> > I think you now sent 5 revisions since a human last replied.
> > 
> > Please stop sending new revisions until you received some proper feedback on the
> > approach from relevant maintainers.
> 
> This is something I conceptualized already early this year, time has
> gone, and there's still no suitable tool to patch these issues. When I
> saw Cells LWN article I realized that container management comes first,
> and let's see a few years more... I got fed up to the situation, and
> thought that if no one bothers to fix the toilet, then I'll have to fix
> it
> 
> I think with the current AI madness giving 8 moths of window to have
> others their own solutions is a lot in such an urgent issue.
> 
> What we absolutely cannot do is to handcuff the management goal and
> security goals. We need a faster path for legacy patching.
> 
> The code surface of runfd() has no formally any obvious top subsystem
> maintainer. And since I based this a lot on SGX experiences and this
> was never taken this far in 2019, I have very few others than David
> than myself from who to ask. I think it was better that I did this
> semi-offensive mode just to spark some fresh thinking.
> 
> For the independent NS features e.g., NS_SET_IDMAP they are of course
> have a maintainer but they I still decoupled from runns().  It moves
> the arrows in the sequence diagram fully to the left lane in every
> IRL softwware package I tried to patch so a practical LLM sec
> problem provably attenuated.

I mean as a security associated in Linux maintainer this is what I
*have* to do at extreme. It was a legit secop. If that looses my
professional brand, likability or whatever, it is a non-concern. I aim
to perform and address the threats when I have necessary knowledge to do
so.  And I give time, bunch of it (8 months this time). If I had known
earlier that nothing's gonna happen I would not have fast-forwarded
12 iterations in 2-3 weeks.

Further, to clear the air a bit I offer to help making Cells great as a
reviewer, as I've dissected it from reading the source, writing ucells
emulator etc. I learned that I was wrong that it is bad. I have clear
idea what I think is good in it and what I think where it surpasses
its boundaries. It is not getting whole a lot attention and as a
reviewer I think it is kind of cool topic.

This is also because it feels stupid to learn fully an implementation
and have no use for the information after.

Br, Jarkko
