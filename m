Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755863;
	b=eHnULcTWb9FbEYZZgiaSTPBfyWxtLYfYPdMBoe9C/T57RzkALBjNf4nQnHH8OsS7Gxoc
	 RcH7LfK7MpLNeS7HyW2/xON19bxCLjm13jRpamu6tLl1N/qoEOEjBd0N8PE3Pjzu5fqZJ
	 RQrvLJBrkv9iPA7FhBfL2LFZZcimt4L69iUfumzrxcG+71OTy/Cq1V9YvMVXxp+PMH2xo
	 /mwhVkjT1zufvecjN79XdOqljVR0qMrtDhboyHsklWpxyNKXCm69+Dy4I50vsxFuWS4/w
	 5QmKPKZmSR+CAfh69GtdgbjvBWymF2dw9muaKq/1npcM2EPb6eo8EyumBOEJ+/Gkh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PMnz+DndE9mDE0xdy6v7r3vGATegQLDkeyHTa3p8p6E=;
	b=ZwWGPYZNrdUTzikHFLtYIt8hwQooIlbvEqanc08BCbex1nOJOBkhnvWXeYLDPM1NS0du
	 mQLQmuzdaXAJXvLYehX5eVkDBupwq+mP83R8Bo18MgWxkIcB938p/H11ZTLP0hQE9HCS2
	 JCv8rFhMMVYB0HXqBbapDhTq+tsND8X6g6j/5HMZpvsS1mMyJcT0gjbXkMXXjUC131EEd
	 m82R3GbZGtjhZD9bV30XnBwn6czeyAs1SkBU8KsyZk5gtKjwYg3/GDNcyvu29OFi/tSCZ
	 aDNmNJscDPM9egJtTE17ltdQacQe+GXOq01fC5kT2XQOQhRhafAe+z0SBi/Ax9+EuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTaG8Ijc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 812ED606A338;
	Tue,  8 Dec 2026 18:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTaG8Ijc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 509921F00936;
	Tue,  8 Dec 2026 18:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755863;
	bh=PMnz+DndE9mDE0xdy6v7r3vGATegQLDkeyHTa3p8p6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VTaG8IjcOk/J12oeyOUebC23+oCMIcimF+wnaoyaX1IgJsIMesxJIIpr8WVyE61Mw
	 N2YeLFDylhHzhYfTs/xYKM2WlGbjEsDbiklWH+NVKvcYjljimAHkRWnLRlyRQL3irs
	 BwwjWedsANAK6VWcFGTU3hhkFEr+0f5KgsQgVDlolk6ZB+JqDC5280z/i7Hs1AIFcu
	 KctAv1xcQ7x5V81RyCBy54jLGXaoWfvyeuk0MSon2DOLDCUmjj5ga5ssy9i9AOm41Q
	 pPQeZZStZKHEgERabNMsFwIihjGspHb0PBvzKsaOUf/rvj/w+uQ3F/G/B7MAjr8xYE
	 ztZcBkHronltw==
Date: Tue, 8 Dec 2026 20:50:59 +0200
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
Message-ID: <axhRk8G2xRhii-09@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
 <axhCfw9CV3ZP8ZKW@kernel.org>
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
In-Reply-To: <axhCfw9CV3ZP8ZKW@kernel.org>

On Tue, Dec 08, 2026 at 07:46:43PM +0200, Jarkko Sakkinen wrote:
> My patch set does not have a "relevant maintainer" or I was not able to
> define it formally at least as it is not e.g. under namespaces as the
> implementation is not coupled.

Formally there is no top subsystem. If agreed, that PID 1 trampoline for
tasks is a namespace specific feature, then it is. As of now, it is
unclear, as this dissection was only now just pointed out.

Br, Jarkko
