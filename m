Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752003;
	b=v4a3KNo53ZyrrZBDHJSgB4cYtZVkKk3dAJvWt3SYJoHT5OYPw51gj7zfsvm2xPu+NZpd
	 5OEhGGf+kwrcWBKGXOkBUWlqRdD/OPZ6oyb1BkDA9iiWb4FJ7vxb0U/Fqms655mZv/A+T
	 axbslzEur288LzcB8bnMXsP49u8I0at6Qv6IhKCLodLi6U6/RsVLhfAvBecPiKCVKY8VO
	 NW/Ji1tC8MVfFpbRAsi0pP8GyFEIaVmouGC5MZk3tkzfEpuNEu4ItekQGxE8KkYdtE9Id
	 qA9aBwMcdTfoCgJCFjb0VF65/sNvn8/iDxgzKCJ62akg9WskeTfbfQsvI+xvwwl8jLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5nfAdVKV1pl6iN0yADrHNEtsM3eSNF+QqFc/IDE8Vxk=;
	b=lOOLlip0yJQuHFLY515z4VjHI/hZkKqHtDfFqCtD+EfFUy9AZ+NqX9t58zkGtZNOHK1N
	 Y+7uvd68u2KwtWh8c2Arm87wz48VXT4f9aPaTaOmJZ9VoqwQskQkoA8C+xXywsY6W4eVk
	 DX1KDMBhwwb1nsMpnFHkhgryqTnpMYNCQmJL5VpttrhtOlSrXXd1Psy4kXoQ8Tv3HPJZi
	 FvB95nBBedvINxQZo/kNjQgE+fI/pZ0mYR6j2WRSOQAGe6v873h0lrIbm7/66UHZzu0AS
	 j2mwc/E6zZb5xB8EZixRzPWHLibjJCyPQqIbs98HssOCi/iUggu+cLDtT8gbyGv87Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOGYRgrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 961E4606A330;
	Tue,  8 Dec 2026 17:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOGYRgrF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 73A531F00A10;
	Tue,  8 Dec 2026 17:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752003;
	bh=5nfAdVKV1pl6iN0yADrHNEtsM3eSNF+QqFc/IDE8Vxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOGYRgrFLsz9omg1Mrrq9MxsJhCsaPG9lPx1ngMZi47+6j4m9UOszT8qP4zvKH38U
	 YQ5b4PNVbt5F15jdRH06JS/sm1OInvnA9wKnLx0/r3d5t+5JTFMxCqGX7WgcRd3KBR
	 looDpgfT1aefE16PfX/rSFKP8FjGgMTi+gS82QIvIxP/Q1yHmxI2iCXS4exsw7kISi
	 FzwgiNjGOuizTm0M8w6f3q2kdQnUAxmSw9N+K31Pc8ZhDJxJ3yOR6fgC8vcadblouR
	 l7EK0+dPUkho5dtsfnsmDANugyRoUfqSlZTjMhh6bkkTQ0ZZHSCc3GFWxADMDxFz+O
	 SsdS9SRptTElw==
Date: Tue, 8 Dec 2026 19:46:39 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, fsdevel@vger.kernel.org,
	bpf@vger.kernel.org, containers@lists.linux.dev,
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
Message-ID: <axhCfw9CV3ZP8ZKW@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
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
In-Reply-To: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>

On Tue, Dec 08, 2026 at 08:27:18AM -0800, Alexei Starovoitov wrote:
> On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> > On 12/8/26 15:44, Jarkko Sakkinen wrote:
> >> This is an outcome of my own analysis, which I'm quite happy about after
> >> all this, as I could understand the role of Cells finaly, and harmonize
> >> the architecture accordingly. My personal take is that the sum is better
> >> than its parts.
> >> 
> >> This is a pretty good ending for this season. I think, despite the mayhem,
> >> it was good that I took this to the end up to this point. I would never
> >> have been able to understand Cells as well as I do now, and get is
> >> value, if I had not gone through the rabbit hole. I'll just leave it
> >> there.
> >> 
> >> Hope this provides some insight, regardless of standing point on this
> >> matter. The definition of Cells can be freely corrected as I just wrote
> >> down my informal understanding of it.
> >> 
> >> Thank you.
> >
> > I think you now sent 5 revisions since a human last replied.
> >
> > Please stop sending new revisions until you received some proper feedback on the
> > approach from relevant maintainers.
> 
> +1
> 
> Jarkko,
> pls stop cc-ing me or bpf mailing list for all future reposts.
> None of it is relevant to bpf.

It's done (the list must have picked by BPF LSM) and in good shape (for
what it is).

I had a hunch given some past experiences that something is going wrong
in separation of concerns in Cells i.e., it can't work in a way it was
defined.

The patch set has been trial to make an argument about separation of
concerns. It has reached that goal with quantitative evidence i.e., it
has really served already its purpose.

The gathered evidence and data is more useful than code here, and now
e.g., in Cells execution can be considered better, and it likely won't
go down the drain.

Here the other option would have been to ignore the topic after reading
the article. Despite all, I believe this option was better take; also
given shortage of feedback on this area for Cells.

My patch set does not have a "relevant maintainer" or I was not able to
define it formally at least as it is not e.g. under namespaces as the
implementation is not coupled.

Since containers are usually a topic that is discussed there, and
usually features are more associated to namespaces than runfd() is, I
guess this is exactly right place to give feedback to the unnamed
maintainers.

What my patch set showed was need for better dissection, and getting rid
of "namespace feature" mindset, which hopefully gets addressed in
somewhere with some kind of more trampoline like tool because the
situation is anyway out there and there's actual need also to patch
legacy systems.

It showed that and capability to resolve concurrency issues at launch
(an example of how to do that plus extensive documentation on
 conditions). Please someone else give your considered opinions
about separation of concerns, and pinpoint the same problems
so that the wagon would finally move. I've done my part now.

Br, Jarkko
