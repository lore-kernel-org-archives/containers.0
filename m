Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673136;
	b=Qlp+IhKpvmmtT9VwXXgT3a6stNIWCshaPlcWCgBwxIvDJHyloHdbANrhdEf0JEe8lxPb
	 bPVLk7ar2vVb93q131a3j+fE+foD2RRe2Z9NMJFa64Cz0dwAagR7LFnspQSuQQ2BTUfhZ
	 SFciZ+OkvpOL43anaflkNZ4JZWgP4D6KQKi3GuO6ZlW+JvnkJz+uNqoTzsmd+iJRAB2yg
	 ax0bw7YSVnTxTk1BiC9n7zgEderp6a+EDNEuehcz6rirxksSxa8A7+10e0AGo0Cp3mmuY
	 d5mfgpHL3eiUloroGEvSk0g6RD3ctG0pAvunoTgtNCo1aqt5Gjl2wm+KNU0TWi8OFIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SVOagT9TGplfRsc55hiIH3mGlsNJNM+9Y5ScFvkgQ7g=;
	b=s+gGRox45mqUnzW0TSPKntOx/GkQ6XtciftRb5zXKf6UUgApKSuQQMRT9d5Y8Hzg3xkH
	 5dcE/k/XO57YsAUAgd1Eaxw3fY2Vs0ruC13i0o+y9GvH11YXyAZjrdKFUNqUIHl0yugpD
	 M7cmDGnlv7TtLWfLcK5vJIStQIb24olZtmJnQfZ5AMsTh92gHzEjZuxNpajuA9UCrukXh
	 SLaxwyl/w7O4JNhyt998/3S47+D1e4oWGFHdAefdWWq/KPRvmqjWVYeJdZmPWn3pGvS5/
	 bzP5YZ4hJ/afkS5ag9BwVWBSAaXjeLxa6XW4kDbum43Hfw9lmsiGnb6URwEoxolIAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAjDzPPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EDB2B606A31C;
	Mon,  7 Dec 2026 19:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAjDzPPm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CAD351F00936;
	Mon,  7 Dec 2026 19:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673135;
	bh=SVOagT9TGplfRsc55hiIH3mGlsNJNM+9Y5ScFvkgQ7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MAjDzPPm3k6e/vbsdItTUoSZgXKXpRCWKW0DbH4iXKgdIBLLhVywxQBdiPLzkm5Bd
	 dieiNBy4LkREq+sUL5T0jO7+d0demwW54Gc3dJl/WrDFnIrEKWcnDHj7f31UORtKPT
	 HlOvOG5Q34gjie1w9A93PZ4vkxRNrasu6UN9Vo5V1j7cXaf1gD0OI9hGx/PeLddV9N
	 +vG9VrvXFaOl5kJc5cF4aufudQRFIwWeQD/ite4YrqXRkfeA6992TZmkNepuikPpXZ
	 I82Kbh6QmO3FHsn+no/rrxUh63bJI8M+dhKOxzH+HSLdaww+oghE3RVJkLrzmxfite
	 dhvXKklVNo9NA==
Date: Mon, 7 Dec 2026 21:52:11 +0200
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
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axcOa43CJu14IM6S@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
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
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>

On Mon, Dec 07, 2026 at 06:40:41AM +0200, Jarkko Sakkinen wrote:
> Add a page that pulls in the existing runfd kernel-doc, describes how
> NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
> up a run, and link it from the userspace API index.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

As the next step I will reintroduce kselftest because only now it is
has an anchor, and I know how it should be in order to make any sense.

It'll be a model-based test with randomized runs and printed seed for
replayability. I'll figure out a common sense model that intersects
with the majority of the runfd.rst constraints.

Then, idea of runfd() will have implementations:

1. The kernel source code.
2. The specification.
3. The kselftest model.

The invariant is that they must be always in-sync while still being
fully decoupled. Redundancy is good if it has a different viewpoint.
They essentially give the rails for a long-term feature life-cycle.

Right after this, I plan to wire and verify the following software
packages:

1. K3s: A VM test.
2. bootc: A VM test in an installation use case.
3. Chromium browser: A bare-metal test. Does not make sense to do all
   the effort and not test Chromium properly.

If any of the above packages hit the wall, there's no reason to continue
this effort. Let's do the science lab and see how it goes.

Br, Jarkko
